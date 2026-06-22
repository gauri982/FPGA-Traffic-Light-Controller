`timescale 1ns/1ps

module tb;

reg clk;
reg reset;

wire [2:0] ns;
wire [2:0] ew;

traffic_light uut(

.clk(clk),
.reset(reset),
.ns(ns),
.ew(ew)

);

initial
begin
clk=0;
forever #5 clk=~clk;
end


initial
begin

reset=1;

#20;

reset=0;

#500;

$finish;

end


initial
begin

$monitor(
"TIME=%0t NS=%b EW=%b",
$time,
ns,
ew
);

end

endmodule