// BCD Counter
// Counts from 0 to 9 and then resets to 0

module bcd_counter (
    input  wire       clk,
    input  wire       reset,
    output reg  [3:0] count
);

always @(posedge clk or posedge reset) begin
    if (reset)
        count <= 4'b0000;
    else if (count == 4'b1001)
        count <= 4'b0000;
    else
        count <= count + 4'b0001;
end

endmodule
