`timescale 1ns / 1ps

module tb_ctrl_unit;

    // Inputs
    reg [5:0] opcode;

    // Outputs
    wire reg_dst;
    wire alu_src;
    wire mem_to_reg;
    wire reg_write;
    wire mem_read;
    wire mem_write;
    wire branch;
    wire jump;
    wire [1:0] alu_op;

    // Instantiate the Unit Under Test (UUT)
    ctrl_unit uut (
        .opcode(opcode), 
        .reg_dst(reg_dst), 
        .alu_src(alu_src), 
        .mem_to_reg(mem_to_reg), 
        .reg_write(reg_write), 
        .mem_read(mem_read), 
        .mem_write(mem_write), 
        .branch(branch), 
        .jump(jump), 
        .alu_op(alu_op)
    );

    initial begin
        $display("Starting Control Unit Simulation...\n");
        
        // --- Test Case 1: R-type ---
        opcode = 6'b000000; #10;
        if ({reg_dst, alu_src, mem_to_reg, reg_write, mem_read, mem_write, branch, jump, alu_op} == 10'b1001000010)
            $display("[PASSED] R-type (000000)");
        else
            $display("[FAILED] R-type (000000) - Expected 10'b1001000010, Got 10'b%b%b%b%b%b%b%b%b%b", 
                     reg_dst, alu_src, mem_to_reg, reg_write, mem_read, mem_write, branch, jump, alu_op);

        // --- Test Case 2: lw ---
        opcode = 6'b100011; #10;
        if ({reg_dst, alu_src, mem_to_reg, reg_write, mem_read, mem_write, branch, jump, alu_op} == 10'b0111100000)
            $display("[PASSED] Load Word (100011)");
        else
            $display("[FAILED] Load Word (100011) - Expected 10'b0111100000, Got 10'b%b%b%b%b%b%b%b%b%b", 
                     reg_dst, alu_src, mem_to_reg, reg_write, mem_read, mem_write, branch, jump, alu_op);

        // --- Test Case 3: sw ---
        opcode = 6'b101011; #10;
        if ({reg_dst, alu_src, mem_to_reg, reg_write, mem_read, mem_write, branch, jump, alu_op} == 10'b0100010000)
            $display("[PASSED] Store Word (101011)");
        else
            $display("[FAILED] Store Word (101011) - Expected 10'b0100010000, Got 10'b%b%b%b%b%b%b%b%b%b", 
                     reg_dst, alu_src, mem_to_reg, reg_write, mem_read, mem_write, branch, jump, alu_op);

        // --- Test Case 4: beq ---
        opcode = 6'b000100; #10;
        if ({reg_dst, alu_src, mem_to_reg, reg_write, mem_read, mem_write, branch, jump, alu_op} == 10'b0000001001)
            $display("[PASSED] Branch On Equal (000100)");
        else
            $display("[FAILED] Branch On Equal (000100) - Expected 10'b0000001001, Got 10'b%b%b%b%b%b%b%b%b%b", 
                     reg_dst, alu_src, mem_to_reg, reg_write, mem_read, mem_write, branch, jump, alu_op);

        // --- Test Case 5: addi ---
        opcode = 6'b001000; #10;
        if ({reg_dst, alu_src, mem_to_reg, reg_write, mem_read, mem_write, branch, jump, alu_op} == 10'b0101000000)
            $display("[PASSED] Add Immediate (001000)");
        else
            $display("[FAILED] Add Immediate (001000) - Expected 10'b0101000000, Got 10'b%b%b%b%b%b%b%b%b%b", 
                     reg_dst, alu_src, mem_to_reg, reg_write, mem_read, mem_write, branch, jump, alu_op);

        // --- Test Case 6: jump ---
        opcode = 6'b000010; #10;
        if ({reg_dst, alu_src, mem_to_reg, reg_write, mem_read, mem_write, branch, jump, alu_op} == 10'b0000000100)
            $display("[PASSED] Jump (000010)");
        else
            $display("[FAILED] Jump (000010) - Expected 10'b0000000100, Got 10'b%b%b%b%b%b%b%b%b%b", 
                     reg_dst, alu_src, mem_to_reg, reg_write, mem_read, mem_write, branch, jump, alu_op);

        // --- Test Case 7: Default/Invalid Opcode ---
        opcode = 6'b111111; #10;
        if ({reg_dst, alu_src, mem_to_reg, reg_write, mem_read, mem_write, branch, jump, alu_op} == 10'b0000000000)
            $display("[PASSED] Default/Invalid Opcode (111111)");
        else
            $display("[FAILED] Default/Invalid Opcode (111111) - Expected all zeros, Got 10'b%b%b%b%b%b%b%b%b%b", 
                     reg_dst, alu_src, mem_to_reg, reg_write, mem_read, mem_write, branch, jump, alu_op);

        $display("\nSimulation Finished.");
       
    end
      
endmodule