

`timescale 1ns/1ps

module testbench;

reg clk;
reg reset;
reg pedestrian_button;

wire A_red, A_yellow, A_green;
wire B_red, B_yellow, B_green;
wire walk, dont_walk;

integer pulse_count;

traffic_light #(
    .S0_TIME(10),
    .S1_TIME(4),
    .S2_TIME(10),
    .S3_TIME(4),
    .S4_TIME(6)
) uut (
    .clk(clk),
    .reset(reset),
    .pedestrian_button(pedestrian_button),
    .A_red(A_red),
    .A_yellow(A_yellow),
    .A_green(A_green),
    .B_red(B_red),
    .B_yellow(B_yellow),
    .B_green(B_green),
    .walk(walk),
    .dont_walk(dont_walk)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

always @(posedge clk or posedge reset) begin
    if (reset)
        pulse_count <= 0;
    else if (uut.button_press)
        pulse_count <= pulse_count + 1;
end

task press_button;
    input integer hold_time;
    begin
        @(negedge clk);
        pedestrian_button = 1;
        #(hold_time);
        @(negedge clk);
        pedestrian_button = 0;
    end
endtask

initial begin
    reset = 1;
    pedestrian_button = 0;

    #12 reset = 0;

    $display("TEST 1: Short button press");
    press_button(20);

    #400;
    $display("TEST 2: Holding the button");
    press_button(120);

    #400;
    $display("TEST 3: Button press at different time");
    press_button(20);

    #400;
    $display("TEST 4: Multiple button presses");
    press_button(20);
    #40;
    press_button(20);

    #500;

    $display("Total detected press pulses = %0d", pulse_count);

    $finish;
end

initial begin
    $monitor("Time=%0t | State=%b | Button=%b | Meta=%b | Sync=%b | Press=%b | Request=%b | WALK=%b | DONT_WALK=%b",
        $time,
        uut.state,
        pedestrian_button,
        uut.button_meta,
        uut.button_sync,
        uut.button_press,
        uut.pedestrian_request,
        walk,
        dont_walk
    );
end

always @(posedge clk) begin
    #1;
    if (!reset) begin
        if (A_green && B_green)
            $fatal(1, "ERROR: Both roads GREEN!");

        if (walk && (!A_red || !B_red || dont_walk))
            $fatal(1, "ERROR: Unsafe pedestrian crossing!");

        if (A_green && (A_yellow || A_red))
            $fatal(1, "ERROR: Invalid Road A lights!");

        if (B_green && (B_yellow || B_red))
            $fatal(1, "ERROR: Invalid Road B lights!");
    end
end

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, testbench);
end

endmodule
