`timescale 1ns/1ps
module tb_mips_top;
    reg clk, rst;

    mips_top uut(.clk(clk), .rst(rst));

   
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        rst = 1;
        #12 rst = 0;   
        @(posedge clk); #1;
        if (uut.u_registerfile.regs[1] == 32'd5)
            $display("INSTR1 (addi $1,$0,5) PASSED: reg1 = %d", uut.u_registerfile.regs[1]);
        else
            $display("INSTR1 FAILED: expected 5, got %d", uut.u_registerfile.regs[1]);

        
        @(posedge clk); #1;
        if (uut.u_registerfile.regs[2] == 32'd3)
            $display("INSTR2 (addi $2,$0,3) PASSED: reg2 = %d", uut.u_registerfile.regs[2]);
        else
            $display("INSTR2 FAILED: expected 3, got %d", uut.u_registerfile.regs[2]);

        @(posedge clk); #1;
        if (uut.u_registerfile.regs[3] == 32'd8)
            $display("INSTR3 (add $3,$1,$2) PASSED: reg3 = %d", uut.u_registerfile.regs[3]);
        else
            $display("INSTR3 FAILED: expected 8, got %d", uut.u_registerfile.regs[3]);

        
        @(posedge clk); #1;
        if (uut.u_data_mem.mem[0] == 32'd8)
            $display("INSTR4 (sw $3,0($0)) PASSED: mem[0] = %d", uut.u_data_mem.mem[0]);
        else
            $display("INSTR4 FAILED: expected 8, got %d", uut.u_data_mem.mem[0]);

        @(posedge clk); #1;
        if (uut.u_registerfile.regs[4] == 32'd8)
            $display("INSTR5 (lw $4,0($0)) PASSED: reg4 = %d", uut.u_registerfile.regs[4]);
        else
            $display("INSTR5 FAILED: expected 8, got %d", uut.u_registerfile.regs[4]);

        $display("=== SIMULATION COMPLETE ===");
        $stop;
    end
endmodule