module traffic_light(

input clk,
input reset,

output reg [2:0] ns,
output reg [2:0] ew

);

parameter GREEN=10;
parameter YELLOW=3;

reg [1:0] state;
reg [4:0] timer;

parameter S0=0;
parameter S1=1;
parameter S2=2;
parameter S3=3;

always @(posedge clk or posedge reset)
begin

if(reset)
begin
state<=S0;
timer<=0;
end

else
begin

timer<=timer+1;

case(state)

S0:
if(timer>=GREEN)
begin
state<=S1;
timer<=0;
end

S1:
if(timer>=YELLOW)
begin
state<=S2;
timer<=0;
end

S2:
if(timer>=GREEN)
begin
state<=S3;
timer<=0;
end

S3:
if(timer>=YELLOW)
begin
state<=S0;
timer<=0;
end

endcase

end

end


always @(*)
begin

case(state)

S0:
begin
ns=3'b010;
ew=3'b000;
end

S1:
begin
ns=3'b001;
ew=3'b000;
end

S2:
begin
ns=3'b000;
ew=3'b010;
end

S3:
begin
ns=3'b000;
ew=3'b001;
end

endcase

end

endmodule