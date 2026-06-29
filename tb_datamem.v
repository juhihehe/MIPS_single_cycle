module tb_datamem;

reg clk;

reg mem_write;
reg mem_read;
reg [31:0]address;
reg [31:0]write_data;
wire [31:0]data_read;

data_mem uut(.clk(clk),
             
				 .mem_write(mem_write),
				 .mem_read(mem_read),
				 .write_data(write_data),
				 .address(address),
				 .data_read(data_read));

initial clk=0;
always #5 clk=~clk;
initial begin
    // Test 1: write 42 to address 0, read it back
    mem_write=1; mem_read=0;
    address=32'd0; write_data=32'd42;
    @(posedge clk); #1;
    
    mem_write=0; mem_read=1;
    address=32'd0;
    #1;
    if(data_read==32'd42)
        $display("WRITE + READ PASSED");
    else
        $display("WRITE + READ FAILED: got %d", data_read);

    // Test 2: write 99 to address 4, read it back
    mem_write=1; mem_read=0;
    address=32'd4; write_data=32'd99;
    @(posedge clk); #1;
    
    mem_write=0; mem_read=1;
    address=32'd4;
    #1;
    if(data_read==32'd99)
        $display("TEST2 PASSED");
    else
        $display("TEST2 FAILED: got %d", data_read);

    $stop;
end
endmodule 