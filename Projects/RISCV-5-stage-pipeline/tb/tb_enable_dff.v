`timescale 1ns/1ps

module enable_dff_tb;

reg clk;
reg d;
reg en;
wire q;

enable_dff dut(.clk(clk),.d(d),.en(en),.q(q));

reg expected_q;
integer errors;

always #5 clk = ~clk;

initial begin
    clk=1'b0;
    en=1'b1;
    d=1'b0;
    expected_q=1'b0;
end

always @(posedge clk) begin
    
    if (en==1'b1) begin
        expected_q=d;
    end
end

initial begin
    errors=0;
    #1;
    @(negedge clk);
    d=1'b0;
    en=1'b1;
    @(negedge clk);
    d=1'b1;
    en=1'b1;
     @(negedge clk);
    d=1'b0;
    en=1'b0;
    @(negedge clk);
    d=1'b1;
    en=1'b0;
    @(negedge clk);
    d=1'b0;
    en=1'b1;
    @(negedge clk);
    d=1'b1;
    en=1'b0;
    #50;
    if (errors==0) begin
        $display("All test cases are passed");
    end
    
    else begin
        $display("Tests failed with %0d errors",errors);
    end
    $finish;
    
  
end

always @(posedge clk) begin
    
    #1;
    if(q!==expected_q) begin
        errors = errors +1;
        $display("FAIL: Time = %0t | Expected = %b | Actual = %b",$time,expected_q,q);
    end

    else begin
         $display("PASS: Time = %0t | Expected = %b | Actual = %b",$time,expected_q,q);
    end
    
   
end

endmodule