`timescale 1ns/1ps
module tb_alucontroller;

  reg[1:0]ALU_Op;
  reg[5:0]funct;
  wire[3:0]alu_ctrl;
  
  alucontroller uut (
           .ALU_Op(ALU_Op),
			  .funct(funct),
			  .alu_ctrl(alu_ctrl)
			  );
			  
	initial begin
	ALU_Op=2'b00;
	#10
	if(alu_ctrl==4'b0010)begin
	$display("ADD for lw/sw successful");
	end else begin 
	$display("ADD for lw/sw not successful");
	end
	ALU_Op=2'b01;
	#10
	if(alu_ctrl==4'b0110)begin
	$display("SUB for lw/sw successful");
	end else begin 
	$display("SUB for lw/sw not successful");
	end
	
	ALU_Op=2'b10; funct=6'b100000;
	#10
	if(alu_ctrl==4'b0010)begin
	$display("ADD successful");
	end else begin 
	$display("ADD not successful");
	end
	
	ALU_Op=2'b10; funct=6'b100010;
	#10
	if(alu_ctrl==4'b0110)begin
	$display("SUB successful");
	end else begin 
	$display("SUB not successful");
	end
	
	ALU_Op=2'b10; funct=6'b100100;
	#10
	if(alu_ctrl==4'b0000)begin
	$display("AND successful");
	end else begin 
	$display("AND not successful");
	end
	
	ALU_Op=2'b10; funct=6'b100101;
	#10
	if(alu_ctrl==4'b0001)begin
	$display("OR successful");
	end else begin 
	$display("OR not successful");
	end
	
   ALU_Op=2'b10; funct=6'b101010;
	#10
	if(alu_ctrl==4'b0111)begin
	$display("SLT successful");
	end else begin 
	$display("SLT not successful");
	end
	
	ALU_Op=2'b10; funct=6'b100111;
	#10
	if(alu_ctrl==4'b1100)begin
	$display("NOR successful");
	end else begin 
	$display("NOR not successful");
	end
	end
endmodule