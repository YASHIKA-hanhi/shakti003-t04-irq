RTL_DIR := ../../rtl/irq
SIM_OUT := irq_clint_tb.vvp

.PHONY: sim clean

sim:
	iverilog -g2005 -o $(SIM_OUT) $(RTL_DIR)/shakti003_irq_clint.v irq_clint_tb.v
	vvp $(SIM_OUT)

clean:
	rm -f $(SIM_OUT) *.vcd