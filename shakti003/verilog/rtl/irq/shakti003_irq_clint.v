`timescale 1ns/1ps

module shakti003_irq_clint (
    input  wire        clk,        // System clock
    input  wire        rst_n,      // Active-low synchronous reset
    input  wire        clk_en,     // Counter enable for mtime (1 = increment)

    input  wire [15:0] reg_addr,   // Byte offset from 0x0200_0000
    input  wire [31:0] reg_wdata,  // Write data from bus/wrapper
    input  wire        reg_we,     // Write enable (1 = write, 0 = read)
    output reg  [31:0] reg_rdata,  // Read data to bus/wrapper

    output wire        irq_timer,  // Machine Timer Interrupt (MTIP) -> CPU core
    output wire        irq_sw      // Machine Software Interrupt (MSIP) -> CPU core
);

    // Internal registers (flip-flops)
    reg        msip_reg;
    reg [63:0] mtime;
    reg [63:0] mtimecmp;

    // Reset, free-running mtime counter, and register writes
    always @(posedge clk) begin
        if (!rst_n) begin
            msip_reg <= 1'b0;
            mtime    <= 64'd0;
            mtimecmp <= 64'hFFFF_FFFF_FFFF_FFFF;
        end else begin
            if (clk_en && !(reg_we &&
    (reg_addr == 16'hBFF8 || reg_addr == 16'hBFFC))) begin
    mtime <= mtime + 64'd1;
end

            if (reg_we) begin
                case (reg_addr)
                    16'h0000: msip_reg        <= reg_wdata[0];
                    16'h4000: mtimecmp[31:0]  <= reg_wdata;
                    16'h4004: mtimecmp[63:32] <= reg_wdata;
                    16'hBFF8: mtime[31:0]     <= reg_wdata;
                    16'hBFFC: mtime[63:32]    <= reg_wdata;
                    default:  ; // Ignore writes to unmapped offsets
                endcase
            end
        end
    end

    // Combinational register reads
    always @(*) begin
        case (reg_addr)
            16'h0000: reg_rdata = {31'd0, msip_reg};
            16'h4000: reg_rdata = mtimecmp[31:0];
            16'h4004: reg_rdata = mtimecmp[63:32];
            16'hBFF8: reg_rdata = mtime[31:0];
            16'hBFFC: reg_rdata = mtime[63:32];
            default:  reg_rdata = 32'd0;
        endcase
    end

    // Interrupt outputs
    assign irq_timer = (mtime >= mtimecmp);
    assign irq_sw    = msip_reg;

endmodule