`timescale 1ns/1ps
module tb_pc;
 
reg clk;
reg rst;
reg [31:0]pc_next;
wire[31:0]pc_out;

pc uut (.clk(clk),
        .rst(rst),
		  .pc_next(pc_next),
		  .pc_out(pc_out));
		  
initial clk=0;
always #5 clk=~clk;

initial begin
rst=0;
pc_next=32'd42;
@(posedge clk); #1;
if(pc_out==32'd42)begin
$display("pc_next is equal to pc_out");
end else begin
$display ("pc_nex is not equal to pc_out");
end

#5;
rst=1;
pc_next=32'd42;
 #1;
if(pc_out==32'd0)begin
$display("reset works!! ");
end else begin
$display("reset doesn't work :(("); 
end
end	  

endmodule 