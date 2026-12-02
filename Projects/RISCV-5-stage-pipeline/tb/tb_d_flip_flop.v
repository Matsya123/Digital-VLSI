`timescale 1ns/1ps

module tb_d_flip_flop;


reg d;
reg clk;
reg rst;
wire q;

dff dut(.d(d),.clk(clk),.rst(rst),.q(q));

reg expected_q;

always #5 clk = ~clk;

initial begin
     d=0;
     clk=0;
     rst=0;
     expected_q=0;
end

always@(posedge clk or posedge rst) begin

    if (rst == 1'b1) begin
    expected_q = 1'b0;
    end
    else begin
    expected_q=d;
    end
end


    // STEP 4: Write stimulus here
initial begin
    @(negedge clk);
    d=1'b1;

    @(negedge clk);
    d=1'b0;
    rst=1'b1;
    #1;
    if (q!==1'b0) begin
        $display("Fail:Asynchornous reset did not work");
    end

    else begin
        $display("Pass:Asynchronous reset worked immediately");
    end

    @(negedge clk);
    d=1'b1;
    rst=1'b0;

    @(negedge clk);
    d=1'b0;
    rst=1'b0;

    #10;
    $finish;

end

    // STEP 5: Write expected-output checker here
always@(posedge clk or posedge rst) begin
    #1;
    if(q!==expected_q) begin
        $display("FAIL: Time = %0t | Expected = %b | Actual = %b",$time,expected_q,q);
    end

    else begin
         $display("PASS: Time = %0t | Expected = %b | Actual = %b",$time,expected_q,q);
    end
end

    // STEP 6: Display final test results


endmodule