`timescale 1ns / 1ps
`default_nettype none

module testbench;
reg sig_tb, clkgen, reset;
wire [2:0] hwy_out, cnt_out;

signal_controller DUT(
    .clkin(clkgen),
    .reset(reset),
    .sig(sig_tb),
    .hwy_sig(hwy_out),
    .cnt_sig(cnt_out)
);
initial begin 
    clkgen = 1'b0;
    reset = 1'b0;
    #5 reset = 1'b1;
    #11 reset = 1'b0;
end

always #5 clkgen = ~clkgen;

initial begin 
    $dumpfile("sim.vcd");
    $dumpvars(0,testbench);
    sig_tb = 1'b0;
    #100;
    sig_tb = 1'b1;
    #100;
    sig_tb = 1'b0;
    #100;
    sig_tb = 1'b1;
    #100;
    $finish;
end

initial begin 
    $monitor($time, " at this time,, the value of the signal is %b, %b", hwy_out, cnt_out);
end
endmodule