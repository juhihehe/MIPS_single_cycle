`timescale 1ns/1ps

module tb_instructionmem;

reg [31:0]address;
wire [31:0]instruction;

instructionmem uut(.address(address),
                   .instruction(instruction)
);

initial begin
address=32'd0; 
#10;
if(instruction==32'h20010005)begin
$display("TEST1 passed");
end else begin
$display("TEST1 failed");
end

address=32'd4; 
#10;
if(instruction==32'h20020003)begin
$display("TEST2 passed");
end else begin
$display("TEST2 failed");
end
 
 address=32'd8; 
#10;
if(instruction==32'h00221820)begin
$display("TEST3 passed");
end else begin
$display("TEST3 failed");
end

address=32'd12; 
#10;
if(instruction==32'hAC030000)begin
$display("TEST4 passed");
end else begin
$display("TEST4 failed");
end

address=32'd16; 
#10;
if(instruction==32'h8C040000)begin
$display("TEST5 passed");
end else begin
$display("TEST5 failed");
end

end
endmodule 