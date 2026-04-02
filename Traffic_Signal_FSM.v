`timescale 1ns/1ps
`default_nettype none
//defined true and false for general readablity
`define TRUE 1'b1
`define FALSE 1'b0

module signal_controller(
    input wire sig, clkin, reset,
    output reg [2:0] hwy_sig, cnt_sig
);
localparam RED = 3'd1, GRE = 3'd2, YEL = 3'd4;
localparam R2Y = 3'd4, Y2G = 3'd2;
localparam S0 = 6'd17, S1 = 6'd36, S2 = 6'd10;
reg [2:0] timer, timer_next;
reg [5:0] state, nextstate;

always@(posedge clkin, posedge reset)begin
    if(reset) begin
        state <= S0;
        timer <= 0;
    end
    else begin
        state <= nextstate;
        timer <= timer_next;
    end
end

always@(*) begin
    nextstate = state;
    timer_next = timer;
    if(timer>0) timer_next = timer-1;
    else if(!timer)begin
        case(sig)
        `TRUE: begin 
        case(state)
        S0:begin
            timer_next = R2Y;
            nextstate = S1;
        end
        S1:begin 
            timer_next= Y2G;
            nextstate = S2;
        end
        S2:begin
            timer_next = R2Y;
            nextstate = S2;
        end
        endcase
        end
        `FALSE: begin
        case(state)
        S0:begin 
            nextstate = S0;
        end
        S1:begin 
            timer_next = Y2G;
            nextstate = S0;
        end
        S2:begin 
            timer_next = R2Y;
            nextstate = S1;
        end
        endcase
        end
        default: nextstate = S0;
        endcase
    end
end
always@(*)begin 
        hwy_sig = state[5:3];
        cnt_sig = state[2:0];
end
endmodule