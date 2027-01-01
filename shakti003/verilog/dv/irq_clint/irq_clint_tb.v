`timescale 1ns/1ps

module irq_clint_tb;
    reg         clk;
    reg         rst_n;
    reg         clk_en;
    reg  [15:0] reg_addr;
    reg  [31:0] reg_wdata;
    reg         reg_we;
    wire [31:0] reg_rdata;
    wire        irq_timer;
    wire        irq_sw;

    integer errors;

    // Instantiate DUT
    shakti003_irq_clint dut (
        .clk       (clk),
        .rst_n     (rst_n),
        .clk_en    (clk_en),
        .reg_addr  (reg_addr),
        .reg_wdata (reg_wdata),
        .reg_we    (reg_we),
        .reg_rdata (reg_rdata),
        .irq_timer (irq_timer),
        .irq_sw    (irq_sw)
    );

    // 100 MHz clock (10 ns period)
    initial clk = 1'b0;
    always #5 clk = ~clk;

    // Helper task: write a 32-bit CLINT register
    task write_reg;
        input [15:0] addr;
        input [31:0] data;
        begin
            @(negedge clk);
            reg_addr  = addr;
            reg_wdata = data;
            reg_we    = 1'b1;
            @(posedge clk);
            @(negedge clk);
            reg_we    = 1'b0;
        end
    endtask

    // Helper task: read & check a 32-bit CLINT register
    task check_reg;
        input [15:0]  addr;
        input [31:0]  expected;
        input [127:0] label;
        begin
            @(negedge clk);
            reg_addr = addr;
            reg_we   = 1'b0;
            #1;
            if (reg_rdata !== expected) begin
                $display("FAIL [%0s]: addr=0x%04h got=0x%08h exp=0x%08h",
                         label, addr, reg_rdata, expected);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        $dumpfile("irq_clint_tb.vcd");
        $dumpvars(0, irq_clint_tb);

        errors    = 0;
        rst_n     = 1'b0;
        clk_en    = 1'b1;
        reg_addr  = 16'd0;
        reg_wdata = 32'd0;
        reg_we    = 1'b0;

        // 1. Reset check
        repeat (3) @(posedge clk);
        rst_n = 1'b1;
        #1;
        check_reg(16'h0000, 32'h0000_0000, "RST_MSIP");
        check_reg(16'h4000, 32'hFFFF_FFFF, "RST_MTIMECMP_LO");
        check_reg(16'h4004, 32'hFFFF_FFFF, "RST_MTIMECMP_HI");
        if (irq_sw !== 1'b0 || irq_timer !== 1'b0) begin
            $display("FAIL: Interrupt active right after reset!");
            errors = errors + 1;
        end

        // 2. Test MSIP (software interrupt)
        write_reg(16'h0000, 32'h0000_0001);
        #1;
        if (irq_sw !== 1'b1) begin
            $display("FAIL: irq_sw did not assert when msip=1");
            errors = errors + 1;
        end
        write_reg(16'h0000, 32'h0000_0000);
        #1;
        if (irq_sw !== 1'b0) begin
            $display("FAIL: irq_sw did not clear when msip=0");
            errors = errors + 1;
        end
                // Additional register read/write tests
        clk_en = 1'b0;

        // Test MTIME lower and upper registers
        write_reg(16'hBFF8, 32'h89ABCDEF);
        write_reg(16'hBFFC, 32'h01234567);

        check_reg(16'hBFF8, 32'h89ABCDEF, "MTIME_LO");
        check_reg(16'hBFFC, 32'h01234567, "MTIME_HI");

        // Test MTIMECMP lower and upper registers
        write_reg(16'h4000, 32'h76543210);
        write_reg(16'h4004, 32'hFEDCBA98);

        check_reg(16'h4000, 32'h76543210, "MTIMECMP_LO");
        check_reg(16'h4004, 32'hFEDCBA98, "MTIMECMP_HI");

        // Test unmapped register address
        check_reg(16'h1234, 32'h00000000, "UNMAPPED_ADDR");

        clk_en = 1'b1;

        // 3. Test MTIMECMP / MTIME (timer interrupt)
        write_reg(16'hBFFC, 32'h0000_0000); // mtime_hi = 0
        write_reg(16'hBFF8, 32'h0000_0000); // mtime_lo = 0
        write_reg(16'h4004, 32'h0000_0000); // mtimecmp_hi = 0
        write_reg(16'h4000, 32'h0000_000A); // mtimecmp_lo = 10

        #1;
        if (irq_timer !== 1'b0) begin
            $display("FAIL: irq_timer asserted too early");
            errors = errors + 1;
        end

        // Wait until mtime reaches >= 10
        repeat (12) @(posedge clk);
        #1;
        if (irq_timer !== 1'b1) begin
            $display("FAIL: irq_timer did not assert when mtime >= mtimecmp");
            errors = errors + 1;
        end

        // Clear timer interrupt by pushing mtimecmp forward
        write_reg(16'h4000, 32'h0000_0064); // mtimecmp_lo = 100
        #1;
        if (irq_timer !== 1'b0) begin
            $display("FAIL: irq_timer did not clear after updating mtimecmp");
            errors = errors + 1;
        end

        // Final result
        if (errors == 0) begin
            $display("All CLINT checks completed with 0 errors.");
            $display("PASS");
        end else begin
            $display("FAIL: %0d error(s) found.", errors);
        end

        $finish;
    end
endmodule