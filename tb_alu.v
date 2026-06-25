`timescale 1ns/1ps

module tb_alu; // 1. Testbench has NO ports!

    // 2. Declare your inputs as local registers (reg)
    reg [31:0] a;
    reg [31:0] b;
    reg [3:0]  alu_ctrl;
    
    // 3. Declare your outputs as local wires
    wire [31:0] c;
    wire        zero;
			
    // 4. Instantiate your Unit Under Test (UUT)
    alu uut(
        .a(a),
        .b(b),
        .alu_ctrl(alu_ctrl),
        .c(c),
        .zero(zero)
    );
			  
    initial begin
        // addition test
        a = 32'd5; b = 32'd3; alu_ctrl = 4'b0010;
        #10;
        if(c == 32'd8) begin
            $display("correct!! addition passed");
        end else begin
            $display("wrong! addition failed expected 8, got %d", c);
        end 

        // subtraction test
        a = 32'd5; b = 32'd3; alu_ctrl = 4'b0110;
        #10;
        if(c == 32'd2) begin
            $display("correct!! subtraction passed");
        end else begin
            $display("wrong! subtraction failed expected 2, got %d", c);
        end 

        // zero test
        a = 32'd5; b = 32'd5; alu_ctrl = 4'b0110;
        #10;
        if(zero == 1'b1) begin // Changed to 1'b1 since zero is a 1-bit wire
            $display("zero flag correct!!");
        end else begin
            $display("zero flag wrong!!");
        end 

        $display("simulation completed");
        $stop;
    end					
endmodule
