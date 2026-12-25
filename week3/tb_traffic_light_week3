// Code your testbench here
// or browse Examples
module tb_traffic_light_week3;

    reg clk;
    reg reset;
    reg button;

    wire A_red, A_yellow, A_green;
    wire B_red, B_yellow, B_green;
    wire pedestrian_walk;

    traffic_light_week3 uut (
        .clk(clk),
        .reset(reset),
        .button(button),
        .A_red(A_red),
        .A_yellow(A_yellow),
        .A_green(A_green),
        .B_red(B_red),
        .B_yellow(B_yellow),
        .B_green(B_green),
        .pedestrian_walk(pedestrian_walk)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_traffic_light_week3);

        clk = 0;
        reset = 1;
        button = 0;

        #20 reset = 0;

        // Press during vehicle green
        #20 button = 1;
        #20 button = 0;

        // Wait for pedestrian phase
        #500;

        // Press during another traffic cycle
        button = 1;
        #20 button = 0;

        #500;
        $finish;
    end

    initial begin
        $monitor(
            "Time=%0t | Button=%b | State=%b | Request=%b | Walk=%b | A_Green=%b | B_Green=%b",
            $time, button, uut.state,
            uut.request_latched, pedestrian_walk,
            A_green, B_green
        );
    end

endmodule
