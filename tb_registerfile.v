`timescale 1ns/1ps
module tb_registerfile;
wire[31:0]data1;
wire[31:0]data2;
reg clk;
reg reg_write;
reg [4:0]rs;
reg [4:0]rd;
reg [4:0]rt;
reg [31:0]write_data;
 
registerfile uut(.clk(clk),
                 .reg_write(reg_write),
					  .rs(rs),
					  .rd(rd),
					  .rt(rt),
					  .write_data(write_data),
					  .data1(data1),
					  .data2(data2)
                 );
initial clk=0;
always #5 clk=~clk;				  
initial begin
    // Test 1: write 42 to reg5, read via data1
    reg_write=1; rd=5'd5; write_data=32'd42;
    @(posedge clk); #1;
    rs=5'd5;
    #1;
    if(data1==32'd42)
        $display("WRITE + READ data1 PASSED");
    else
        $display("WRITE + READ data1 FAILED: got %d", data1);

    // Test 2: write 99 to reg7, read via data2
    reg_write=1; rd=5'd7; write_data=32'd99;
    @(posedge clk); #1;
    rt=5'd7;
    #1;
    if(data2==32'd99)
        $display("WRITE + READ data2 PASSED");
    else
        $display("WRITE + READ data2 FAILED: got %d", data2);

    // Test 3: write disable
    reg_write=0; rd=5'd5; write_data=32'd999;
    @(posedge clk); #1;
    rs=5'd5;
    #1;
    if(data1==32'd42)
        $display("WRITE DISABLE PASSED");
    else
        $display("WRITE DISABLE FAILED");

    // Test 4: $zero protection
    reg_write=1; rd=5'd0; write_data=32'd999;
    @(posedge clk); #1;
    rs=5'd0;
    #1;
    if(data1==32'd0)
        $display("ZERO PROTECT PASSED");
    else
        $display("ZERO PROTECT FAILED");

    $stop;
end
endmodule