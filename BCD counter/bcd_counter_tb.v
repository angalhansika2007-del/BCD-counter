// Testbench for BCD Counter

module bcd_counter_tb;

    reg clk;
    reg reset;
    wire [3:0] count;

    // Instantiate BCD Counter
    bcd_counter uut (
        .clk(clk),
        .reset(reset),
        .count(count)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        // Initialize
        clk = 0;
        reset = 1;

        // Display output
        $monitor("Time = %0t | Reset = %b | BCD Count = %d | Binary = %b",
                 $time, reset, count, count);

        // Release reset
        #10 reset = 0;

        // Run counter
        #110;

        // Reset counter
        reset = 1;
        #10;

        $finish;
    end

endmodule
