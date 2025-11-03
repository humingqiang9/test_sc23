// Testbench for D Flip-Flop
module tb_d_flipflop;

    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Outputs
    wire q;

    // Instantiate the D Flip-Flop module
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle clock every 5 time units
    end

    // Test sequence
    initial begin
        // Initialize inputs
        reset = 1;
        d = 0;
        
        // Apply reset
        #10;
        reset = 0;
        
        // Test data input changes
        #10 d = 1;
        #10 d = 0;
        #10 d = 1;
        #10 d = 0;
        
        // Apply reset again
        #10 reset = 1;
        #10 reset = 0;
        
        // More data tests
        d = 1;
        #10 d = 0;
        #10 d = 1;
        
        // End simulation
        #20 $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b", $time, reset, d, q);
    end

endmodule