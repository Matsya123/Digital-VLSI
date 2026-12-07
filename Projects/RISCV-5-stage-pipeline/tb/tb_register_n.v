`timescale 1ns/1ps

module register_n_tb;

localparam WIDTH =  4;

reg clk;
reg rst;
reg en;
reg [WIDTH-1:0]d;
wire [WIDTH-1:0]q;

register_n #(.WIDTH(4)) dut(.clk(clk),.rst(rst),.en(en),.d(d),.q(q));

reg [WIDTH-1:0]expected_q;
integer errors;

always #5 clk = ~clk ;

initial begin
    clk = 0;
    rst = 1;
    en = 0;
    d = 4'b0110;
    expected_q = 0;
    errors = 0;
end 
    

always@(posedge clk)begin
    if(rst)
    expected_q<=0;
    else if(en)
    expected_q<=d;
end

always@(posedge clk)begin
    #1;
    if(q!==expected_q)begin
        errors = errors+1;
        $display("FAIL:Time = %0t|Expected:%b|Actual:%b",$time,expected_q,q);
    end
    else begin
         $display("PASS:Time = %0t|Expected:%b|Actual:%b",$time,expected_q,q);
    end
end
    
initial begin  
    
   
    @(posedge clk);
    #1;
    
  
    
    @(negedge clk);
    
    rst = 0;
    en=1;
    d=4'b0110;
    @(posedge clk);
    #1;
    
   

    
    @(negedge clk);
    
    en=0;
    d=4'b1000;
    @(posedge clk);
    #1;
  
   
    @(negedge clk);
    
    rst=1;
    en=1;
    d=4'b1111;
    @(posedge clk);
    #2;
   

    if (errors==0) begin
        $display("All test cases are passed");
    end
    
    else begin
        $display("Tests failed with %b errors",errors);
    end
    $finish;
    
end

endmodule