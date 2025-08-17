`timescale 1ns / 1ps
// Engineer: Manish Kumar
// Create Date: 03.06.2023 16:47:34
// Module Name: parking_system

module parking_system(
input clock,    // fpga clock 100MHz
input [4:0] parking_slots, //parking slot available. total 5 slots.
output reg [4:0] parking_slots_available,  //one led indicates whether car is park or not.
output [7:0] seg,  //seven segment for parking is OPEN or FULL.
output reg [3:0] an
    );
    
reg [3:0] display; //declaring display OPEN or FULL as register.
seven_segment ss1(display, seg); //Initialing sevent segment display.

wire slow_clock;  // slow clock to toggle the seven segments.
slow_clock sc1(clock, slow_clock); 

reg [1:0] enable=0; //declaring the 4 enable, one each for each segment as register

// If a parking slot is occupied turn the led OFF, else if empty then led is ON.
always@(parking_slots)
begin
case(parking_slots)
0:parking_slots_available=5'b11111;
1:parking_slots_available=5'b11110;
2:parking_slots_available=5'b11101;
3:parking_slots_available=5'b11100;
4:parking_slots_available=5'b11011;
5:parking_slots_available=5'b11010; 
6:parking_slots_available=5'b11001;
7:parking_slots_available=5'b11000; 
8:parking_slots_available=5'b10111; 
9:parking_slots_available=5'b10110;
10:parking_slots_available=5'b10101; 
11:parking_slots_available=5'b10100;
12:parking_slots_available=5'b10011;
13:parking_slots_available=5'b10010;
14:parking_slots_available=5'b10001;
15:parking_slots_available=5'b10000;
16:parking_slots_available=5'b01111;
17:parking_slots_available=5'b01110;
18:parking_slots_available=5'b01101;
19:parking_slots_available=5'b01100;
20:parking_slots_available=5'b01011;
21:parking_slots_available=5'b01010;
22:parking_slots_available=5'b01001;
23:parking_slots_available=5'b01000;
24:parking_slots_available=5'b00111;
25:parking_slots_available=5'b00110;
26:parking_slots_available=5'b00101;
27:parking_slots_available=5'b00100;
28:parking_slots_available=5'b00011;
29:parking_slots_available=5'b00010;
30:parking_slots_available=5'b00001;
31:parking_slots_available=5'b00000;
endcase
end

//Creating a counter to toggle the four seven segments
always@(posedge slow_clock)
begin
enable<=enable +1;
end
//enabling one segment at a time and displaying the character
always@(posedge slow_clock)
begin
//If all parking slots are occupied, if this statement below is true
if (parking_slots[0] & parking_slots[1] & parking_slots[2] & parking_slots[3] & parking_slots[4])
begin
//what happens when a specific segment is ON
case(enable)
2'b00:
begin
display =0; // right most segment should display L
an =4'b1110; //right most seven segment display is enabled
end 

2'b01:
begin
display=0; //2nd right most should display L
an =4'b1101; //2nd right most seven segment display is enabled
end

2'b10:
begin
display=1; //2nd left most should display U
an =4'b1011; //2nd left most seven segment display is enabled
end

2'b11:
begin
display=2; // left most should display F
an =4'b0111; //left most seven segment display is enabled
end
endcase
end

else if((parking_slots[0] & parking_slots[1] & parking_slots[2] & parking_slots[3] & parking_slots[4])!=1)
begin
case(enable)
2'b00:
begin
display =6; //right most seven segment should display N
an = 4'b1110; //right most seven segment is enabled
end

2'b01:
begin
display =5; // 2nd right most seven segment display E
an =4'b1101; //2nd right most segment is enabled
end

2'b10:
begin
display =4; // 2nd left most seven segment display P
an =4'b1011; //2nd left most segment is enabled
end

2'b11:
begin
display =3; // left most seven segment display O
an =4'b0111; // left most seven segment is enabled
end
endcase
end
end
   
endmodule


module slow_clock(input clk_in, output reg clk_out);
reg [20:0] period_count = 0;
always@(posedge clk_in)
if(period_count!= 500000-1)
begin
period_count<=period_count+1;
clk_out=0;
end
else
begin
period_count<=0;
clk_out<=1;
end
endmodule

module seven_segment(display,seg);
input [3:0] display;
output reg [7:0] seg;
always@(display)
begin
case(display)
//       a......gh
0:seg =8'b11000111;  //"L"
1:seg =8'b11000001;  //"U"
2:seg =8'b10001110;  //"F"
3:seg =8'b11000000;  //"O"
4:seg =8'b10001100;  //"P"
5:seg =8'b10000110;  //"E"
6:seg =8'b10101011;  //"N"
endcase
end
endmodule
