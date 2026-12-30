
`timescale 1ns/1ps

module traffic_light(
    input clk,
    input reset,
    input pedestrian_button,

    output reg A_red,
    output reg A_yellow,
    output reg A_green,

    output reg B_red,
    output reg B_yellow,
    output reg B_green,

    output reg walk,
    output reg dont_walk
);

// FSM states
parameter S0 = 3'b000;
parameter S1 = 3'b001;
parameter S2 = 3'b010;
parameter S3 = 3'b011;
parameter S4 = 3'b100;

// State timings
parameter S0_TIME = 100;
parameter S1_TIME = 20;
parameter S2_TIME = 100;
parameter S3_TIME = 20;
parameter S4_TIME = 50;

reg [2:0] state, next_state;
reg [31:0] count;
reg [31:0] state_time;

// 1. Two-flip-flop synchronizer
reg button_meta;
reg button_sync;

always @(posedge clk or posedge reset)
begin
    if (reset) begin
        button_meta <= 0;
        button_sync <= 0;
    end
    else begin
        button_meta <= pedestrian_button;
        button_sync <= button_meta;
    end
end

// 2. Rising-edge detection
reg button_prev;
wire button_press;

assign button_press = button_sync & ~button_prev;

always @(posedge clk or posedge reset)
begin
    if (reset)
        button_prev <= 0;
    else
        button_prev <= button_sync;
end

// 3. Pedestrian request latch
reg pedestrian_request;

always @(posedge clk or posedge reset)
begin
    if (reset)
        pedestrian_request <= 0;
    else if (state == S4)
        pedestrian_request <= 0;
    else if (button_press)
        pedestrian_request <= 1;
end

// 4. State register and timer
always @(posedge clk or posedge reset)
begin
    if (reset) begin
        state <= S0;
        count <= 0;
    end
    else if (count >= state_time - 1) begin
        state <= next_state;
        count <= 0;
    end
    else begin
        count <= count + 1;
    end
end

// 5. Next-state logic
always @(*)
begin
    case (state)

        S0: next_state = S1;
        S1: next_state = S2;
        S2: next_state = S3;

        S3: begin
            if (pedestrian_request)
                next_state = S4;
            else
                next_state = S0;
        end

        S4: next_state = S0;

        default: next_state = S0;

    endcase
end

// 6. State timing logic
always @(*)
begin
    case (state)

        S0: state_time = S0_TIME;
        S1: state_time = S1_TIME;
        S2: state_time = S2_TIME;
        S3: state_time = S3_TIME;
        S4: state_time = S4_TIME;

        default: state_time = S0_TIME;

    endcase
end

// 7. Traffic-light and pedestrian output logic
always @(*)
begin
    A_red = 0;
    A_yellow = 0;
    A_green = 0;

    B_red = 0;
    B_yellow = 0;
    B_green = 0;

    walk = 0;
    dont_walk = 1;

    case (state)

        S0: begin
            A_green = 1;
            B_red = 1;
        end

        S1: begin
            A_yellow = 1;
            B_red = 1;
        end

        S2: begin
            A_red = 1;
            B_green = 1;
        end

        S3: begin
            A_red = 1;
            B_yellow = 1;
        end

        S4: begin
            A_red = 1;
            B_red = 1;
            walk = 1;
            dont_walk = 0;
        end

        default: begin
            A_red = 1;
            B_red = 1;
        end

    endcase
end

endmodule
