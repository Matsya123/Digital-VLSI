module enable_dff (
    input wire clk,
    input wire d,
    input wire en,
    output reg q
);
    always @(posedge clk) begin
        if (en==1'b1) begin
            q<=d;
        end
        
    end
endmodule