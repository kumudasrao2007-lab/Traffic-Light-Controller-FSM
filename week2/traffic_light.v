module traffic_light(
    input clk,
    input reset,
    output reg A_red,
    output reg A_yellow,
    output reg A_green,
    output reg B_red,
    output reg B_yellow,
    output reg B_green
);

parameter S0 = 2'b00;
parameter S1 = 2'b01;
parameter S2 = 2'b10;
parameter S3 = 2'b11;

reg [1:0] state;
reg [1:0] next_state;
reg [31:0] count;
reg [31:0] state_time;

parameter S0_TIME = 100;
parameter S1_TIME = 20;
parameter S2_TIME = 100;
parameter S3_TIME = 20;

// State register and timer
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

// Next state logic
always @(*)
begin
    case (state)
        S0: next_state = S1;
        S1: next_state = S2;
        S2: next_state = S3;
        S3: next_state = S0;
        default: next_state = S0;
    endcase
end

// State timing
always @(*)
begin
    case (state)
        S0: state_time = S0_TIME;
        S1: state_time = S1_TIME;
        S2: state_time = S2_TIME;
        S3: state_time = S3_TIME;
        default: state_time = S0_TIME;
    endcase
end

// Traffic light output logic
always @(*)
begin
    A_red = 0;
    A_yellow = 0;
    A_green = 0;
    B_red = 0;
    B_yellow = 0;
    B_green = 0;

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
    endcase
end

endmodule
