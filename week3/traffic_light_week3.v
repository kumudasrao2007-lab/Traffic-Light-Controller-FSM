// Code your design here
module traffic_light_week3(
    input clk,
    input reset,
    input button,

    output reg A_red,
    output reg A_yellow,
    output reg A_green,

    output reg B_red,
    output reg B_yellow,
    output reg B_green,

    output reg pedestrian_walk
);

    // Five FSM states
    parameter S0 = 3'b000;
    parameter S1 = 3'b001;
    parameter S2 = 3'b010;
    parameter S3 = 3'b011;
    parameter S4 = 3'b100; // Pedestrian crossing

    reg [2:0] state;
    reg [2:0] next_state;

    reg [31:0] count;
    reg [31:0] state_time;

    parameter S0_TIME = 100;
    parameter S1_TIME = 20;
    parameter S2_TIME = 100;
    parameter S3_TIME = 20;
    parameter S4_TIME = 100; // Pedestrian walk duration

    // Pedestrian request signals
    wire request_latched;
    wire clear_request;

    // Connect pedestrian request module
    pedestrian_request ped_req (
        .clk(clk),
        .reset(reset),
        .button(button),
        .clear_request(clear_request),
        .request_latched(request_latched)
    );

    // Clear request at the end of pedestrian phase
    assign clear_request =
        (state == S4) && (count >= state_time - 1);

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

            S1: begin
                if (request_latched)
                    next_state = S4;
                else
                    next_state = S2;
            end

            S2: next_state = S3;

            S3: begin
                if (request_latched)
                    next_state = S4;
                else
                    next_state = S0;
            end

            S4: next_state = S0;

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
            S4: state_time = S4_TIME;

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

        pedestrian_walk = 0;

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
                pedestrian_walk = 1;
            end

        endcase
    end

endmodule
module pedestrian_request (
    input clk,
    input reset,
    input button,
    input clear_request,
    output reg request_latched
);

    reg ff1, ff2;
    reg previous;

    wire rising_edge;
    assign rising_edge = ff2 & ~previous;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            ff1 <= 0;
            ff2 <= 0;
            previous <= 0;
        end
        else begin
            ff1 <= button;
            ff2 <= ff1;
            previous <= ff2;
        end
    end

    always @(posedge clk or posedge reset) begin
        if (reset)
            request_latched <= 0;
        else if (rising_edge)
            request_latched <= 1;
        else if (clear_request)
            request_latched <= 0;
    end

endmodule
