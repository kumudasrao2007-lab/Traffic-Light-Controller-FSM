`timescale 1ns/1ps

module testbench;

reg clk;
reg reset;

wire A_red, A_yellow, A_green;
wire B_red, B_yellow, B_green;

traffic_light uut (
    .clk(clk),
    .reset(reset),
    .A_red(A_red),
    .A_yellow(A_yellow),
    .A_green(A_green),
    .B_red(B_red),
    .B_yellow(B_yellow),
    .B_green(B_green)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Reset and simulation
initial begin
  $dumpfile("dump.vcd");
$dumpvars(0, testbench);
    reset = 1;
    #12 reset = 0;

    #2400;

    $finish;
end

// Display traffic light outputs
initial begin
    $monitor("Time=%0t | A: R=%b Y=%b G=%b | B: R=%b Y=%b G=%b",
        $time, A_red, A_yellow, A_green,
        B_red, B_yellow, B_green);
end

endmodule
