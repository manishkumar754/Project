# File saved with Nlview 6.8.5  2018-01-30 bk=1.4354 VDI=40 GEI=35 GUI=JA:1.6 non-TLS
# 
# non-default properties - (restore without -noprops)
property attrcolor #000000
property attrfontsize 8
property autobundle 1
property backgroundcolor #ffffff
property boxcolor0 #000000
property boxcolor1 #000000
property boxcolor2 #000000
property boxinstcolor #000000
property boxpincolor #000000
property buscolor #008000
property closeenough 5
property createnetattrdsp 2048
property decorate 1
property elidetext 40
property fillcolor1 #ffffcc
property fillcolor2 #dfebf8
property fillcolor3 #f0f0f0
property gatecellname 2
property instattrmax 30
property instdrag 15
property instorder 1
property marksize 12
property maxfontsize 12
property maxzoom 5
property netcolor #19b400
property objecthighlight0 #ff00ff
property objecthighlight1 #ffff00
property objecthighlight2 #00ff00
property objecthighlight3 #ff6666
property objecthighlight4 #0000ff
property objecthighlight5 #ffc800
property objecthighlight7 #00ffff
property objecthighlight8 #ff00ff
property objecthighlight9 #ccccff
property objecthighlight10 #0ead00
property objecthighlight11 #cefc00
property objecthighlight12 #9e2dbe
property objecthighlight13 #ba6a29
property objecthighlight14 #fc0188
property objecthighlight15 #02f990
property objecthighlight16 #f1b0fb
property objecthighlight17 #fec004
property objecthighlight18 #149bff
property objecthighlight19 #eb591b
property overlapcolor #19b400
property pbuscolor #000000
property pbusnamecolor #000000
property pinattrmax 20
property pinorder 2
property pinpermute 0
property portcolor #000000
property portnamecolor #000000
property ripindexfontsize 8
property rippercolor #000000
property rubberbandcolor #000000
property rubberbandfontsize 12
property selectattr 0
property selectionappearance 2
property selectioncolor #0000ff
property sheetheight 44
property sheetwidth 68
property showmarks 1
property shownetname 0
property showpagenumbers 1
property showripindex 4
property timelimit 1
#
module new parking_system work:parking_system:NOFILE -nosplit
load symbol RTL_MUX4 work MUX pinBus I0 input.left [3:0] pinBus I1 input.left [3:0] pinBus I2 input.left [3:0] pinBus I3 input.left [3:0] pinBus O output.right [3:0] pinBus S input.bot [1:0] fillcolor 1
load symbol RTL_MUX5 work MUX pin I0 input.left pin I1 input.left pin O output.right pin S input.bot fillcolor 1
load symbol RTL_NEQ work RTL(!=) pin O output.right pinBus I0 input.left [31:0] pinBus I1 input.left [31:0] fillcolor 1
load symbol RTL_AND6 work AND pinBus I0 input [31:0] pinBus I1 input [31:0] pinBus O output [31:0] fillcolor 1
load symbol RTL_AND2 work AND pin I0 input pin I1 input pin O output fillcolor 1
load symbol RTL_MUX1 work MUX pinBus I0 input.left [1:0] pinBus I1 input.left [1:0] pinBus I2 input.left [1:0] pinBus I3 input.left [1:0] pinBus O output.right [1:0] pinBus S input.bot [1:0] fillcolor 1
load symbol RTL_MUX2 work MUX pinBus I0 input.left [2:0] pinBus I1 input.left [2:0] pinBus I2 input.left [2:0] pinBus I3 input.left [2:0] pinBus O output.right [2:0] pinBus S input.bot [1:0] fillcolor 1
load symbol RTL_MUX0 work MUX pin S input.bot pinBus I0 input.left [1:0] pinBus I1 input.left [3:0] pinBus O output.right [3:0] fillcolor 1
load symbol RTL_ADD0 work RTL(+) pin I1 input.left pinBus I0 input.left [1:0] pinBus O output.right [1:0] fillcolor 1
load symbol RTL_ROM2 work GEN pinBus A input.left [4:0] pinBus O output.right [4:0] fillcolor 1
load symbol slow_clock work:slow_clock:NOFILE HIERBOX pin clock input.left pin led output.right boxcolor 1 fillcolor 2 minwidth 13%
load symbol seven_segment work:seven_segment:NOFILE HIERBOX pinBus display input.left [3:0] pinBus seg output.right [6:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol RTL_REG__BREG_2 work[3:0]ssww GEN pin C input.clk.left pin CE input.left pinBus D input.left [3:0] pinBus Q output.right [3:0] fillcolor 1 sandwich 3 prop @bundle 4
load symbol RTL_REG__BREG_1 work[1:0]sww GEN pin C input.clk.left pinBus D input.left [1:0] pinBus Q output.right [1:0] fillcolor 1 sandwich 3 prop @bundle 2
load port clock input -pg 1 -y 380
load portBus an output [3:0] -attr @name an[3:0] -pg 1 -y 220
load portBus seg output [6:0] -attr @name seg[6:0] -pg 1 -y 450
load portBus parking_slots input [4:0] -attr @name parking_slots[4:0] -pg 1 -y 460
load portBus parking_slots_available output [4:0] -attr @name parking_slots_available[4:0] -pg 1 -y 350
load inst an_i RTL_MUX4 work -attr @cell(#000000) RTL_MUX -pinBusAttr I0 @name I0[3:0] -pinBusAttr I0 @attr V=B\"1110\",\ S=2'b00 -pinBusAttr I1 @name I1[3:0] -pinBusAttr I1 @attr V=B\"1101\",\ S=2'b01 -pinBusAttr I2 @name I2[3:0] -pinBusAttr I2 @attr V=B\"1011\",\ S=2'b10 -pinBusAttr I3 @name I3[3:0] -pinBusAttr I3 @attr V=B\"0111\",\ S=2'b11 -pinBusAttr O @name O[3:0] -pinBusAttr S @name S[1:0] -pg 1 -lvl 8 -y 90
load inst an_i__0 RTL_MUX5 work -attr @cell(#000000) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 8 -y 260
load inst display1_i RTL_AND6 work -attr @cell(#000000) RTL_AND -pinBusAttr I0 @name I0[31:0] -pinBusAttr I1 @name I1[31:0] -pinBusAttr O @name O[31:0] -pg 1 -lvl 5 -y 500
load inst display_i__1 RTL_MUX0 work -attr @cell(#000000) RTL_MUX -pinBusAttr I0 @name I0[1:0] -pinBusAttr I0 @attr S=1'b1 -pinBusAttr I1 @name I1[3:0] -pinBusAttr I1 @attr S=default -pinBusAttr O @name O[3:0] -pg 1 -lvl 7 -y 260
load inst display_i__2 RTL_MUX5 work -attr @cell(#000000) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 7 -y 450
load inst ss1 seven_segment work:seven_segment:NOFILE -autohide -attr @cell(#000000) seven_segment -pinBusAttr display @name display[3:0] -pinBusAttr seg @name seg[6:0] -pg 1 -lvl 9 -y 440
load inst an_reg[3:0] RTL_REG__BREG_2 work[3:0]ssww -attr @cell(#000000) RTL_REG -pg 1 -lvl 9 -y 220
load inst display3_i__0 RTL_AND2 work -attr @cell(#000000) RTL_AND -pg 1 -lvl 4 -y 390
load inst display_i RTL_MUX1 work -attr @cell(#000000) RTL_MUX -pinBusAttr I0 @name I0[1:0] -pinBusAttr I0 @attr S=2'b00 -pinBusAttr I1 @name I1[1:0] -pinBusAttr I1 @attr S=2'b01 -pinBusAttr I2 @name I2[1:0] -pinBusAttr I2 @attr V=B\"01\",\ S=2'b10 -pinBusAttr I3 @name I3[1:0] -pinBusAttr I3 @attr V=B\"10\",\ S=2'b11 -pinBusAttr O @name O[1:0] -pinBusAttr S @name S[1:0] -pg 1 -lvl 6 -y 90
load inst display_reg[3:0] RTL_REG__BREG_2 work[3:0]ssww -attr @cell(#000000) RTL_REG -pg 1 -lvl 8 -y 450
load inst display3_i RTL_AND6 work -attr @cell(#000000) RTL_AND -pinBusAttr I0 @name I0[31:0] -pinBusAttr I1 @name I1[31:0] -pinBusAttr O @name O[31:0] -pg 1 -lvl 3 -y 480
load inst enable0_i RTL_ADD0 work -attr @cell(#000000) RTL_ADD -pinBusAttr I0 @name I0[1:0] -pinBusAttr O @name O[1:0] -pg 1 -lvl 4 -y 260
load inst display2_i__0 RTL_AND2 work -attr @cell(#000000) RTL_AND -pg 1 -lvl 5 -y 400
load inst display2_i RTL_AND6 work -attr @cell(#000000) RTL_AND -pinBusAttr I0 @name I0[31:0] -pinBusAttr I1 @name I1[31:0] -pinBusAttr O @name O[31:0] -pg 1 -lvl 4 -y 490
load inst sc1 slow_clock work:slow_clock:NOFILE -autohide -attr @cell(#000000) slow_clock -pg 1 -lvl 1 -y 310
load inst enable_reg[1:0] RTL_REG__BREG_1 work[1:0]sww -attr @cell(#000000) RTL_REG -pg 1 -lvl 5 -y 250
load inst display0_i RTL_NEQ work -attr @cell(#000000) RTL_NEQ -pinBusAttr I0 @name I0[31:0] -pinBusAttr I1 @name I1[31:0] -pinBusAttr I1 @attr V=X\"00000001\" -pg 1 -lvl 6 -y 530
load inst display1_i__0 RTL_AND2 work -attr @cell(#000000) RTL_AND -pg 1 -lvl 6 -y 410
load inst display4_i__0 RTL_AND2 work -attr @cell(#000000) RTL_AND -pg 1 -lvl 3 -y 380
load inst display4_i RTL_AND6 work -attr @cell(#000000) RTL_AND -pinBusAttr I0 @name I0[31:0] -pinBusAttr I1 @name I1[31:0] -pinBusAttr O @name O[31:0] -pg 1 -lvl 2 -y 470
load inst display_i__0 RTL_MUX2 work -attr @cell(#000000) RTL_MUX -pinBusAttr I0 @name I0[2:0] -pinBusAttr I0 @attr V=B\"110\",\ S=2'b00 -pinBusAttr I1 @name I1[2:0] -pinBusAttr I1 @attr V=B\"101\",\ S=2'b01 -pinBusAttr I2 @name I2[2:0] -pinBusAttr I2 @attr V=B\"100\",\ S=2'b10 -pinBusAttr I3 @name I3[2:0] -pinBusAttr I3 @attr V=B\"011\",\ S=2'b11 -pinBusAttr O @name O[2:0] -pinBusAttr S @name S[1:0] -pg 1 -lvl 6 -y 270
load inst parking_slots_available_i RTL_ROM2 work -attr @cell(#000000) RTL_ROM -pinBusAttr A @name A[4:0] -pinBusAttr O @name O[4:0] -pg 1 -lvl 9 -y 350
load net display2_i_n_15 -attr @rip O[16] -pin display1_i I0[16] -pin display2_i O[16]
load net display1_i_n_5 -attr @rip O[26] -pin display0_i I0[26] -pin display1_i O[26]
load net display3_i_n_20 -attr @rip O[11] -pin display2_i I0[11] -pin display3_i O[11]
load net display4_i_n_1 -attr @rip O[30] -pin display3_i I0[30] -pin display4_i O[30]
load net parking_slots_available[0] -attr @rip O[0] -port parking_slots_available[0] -pin parking_slots_available_i O[0]
load net slow_clock -pin an_reg[3:0] C -pin display_reg[3:0] C -pin enable_reg[1:0] C
netloc slow_clock 1 4 5 870 190 NJ 190 NJ 190 1770 200 NJ
load net display2_i_n_16 -attr @rip O[15] -pin display1_i I0[15] -pin display2_i O[15]
load net display1_i_n_6 -attr @rip O[25] -pin display0_i I0[25] -pin display1_i O[25]
load net display3_i_n_21 -attr @rip O[10] -pin display2_i I0[10] -pin display3_i O[10]
load net display4_i_n_2 -attr @rip O[29] -pin display3_i I0[29] -pin display4_i O[29]
load net enable0[0] -attr @rip O[0] -pin enable0_i O[0] -pin enable_reg[1:0] D[0]
load net display1_i_n_7 -attr @rip O[24] -pin display0_i I0[24] -pin display1_i O[24]
load net an[2] -attr @rip 2 -port an[2] -pin an_reg[3:0] Q[2]
load net display2_i_n_17 -attr @rip O[14] -pin display1_i I0[14] -pin display2_i O[14]
load net display3_i_n_22 -attr @rip O[9] -pin display2_i I0[9] -pin display3_i O[9]
load net display4_i_n_3 -attr @rip O[28] -pin display3_i I0[28] -pin display4_i O[28]
load net display1_i_n_8 -attr @rip O[23] -pin display0_i I0[23] -pin display1_i O[23]
load net display2_i_n_18 -attr @rip O[13] -pin display1_i I0[13] -pin display2_i O[13]
load net display3_i_n_23 -attr @rip O[8] -pin display2_i I0[8] -pin display3_i O[8]
load net display4_i_n_4 -attr @rip O[27] -pin display3_i I0[27] -pin display4_i O[27]
load net display1_i_n_9 -attr @rip O[22] -pin display0_i I0[22] -pin display1_i O[22]
load net display2_i_n_19 -attr @rip O[12] -pin display1_i I0[12] -pin display2_i O[12]
load net display3_i_n_24 -attr @rip O[7] -pin display2_i I0[7] -pin display3_i O[7]
load net display4_i_n_5 -attr @rip O[26] -pin display3_i I0[26] -pin display4_i O[26]
load net display3_i_n_0 -attr @rip O[31] -pin display2_i I0[31] -pin display3_i O[31]
load net display3_i_n_25 -attr @rip O[6] -pin display2_i I0[6] -pin display3_i O[6]
load net display4_i_n_6 -attr @rip O[25] -pin display3_i I0[25] -pin display4_i O[25]
load net display3_i_n_1 -attr @rip O[30] -pin display2_i I0[30] -pin display3_i O[30]
load net display3_i_n_26 -attr @rip O[5] -pin display2_i I0[5] -pin display3_i O[5]
load net display4_i_n_7 -attr @rip O[24] -pin display3_i I0[24] -pin display4_i O[24]
load net seg[2] -attr @rip seg[2] -port seg[2] -pin ss1 seg[2]
load net display3_i_n_2 -attr @rip O[29] -pin display2_i I0[29] -pin display3_i O[29]
load net display3_i_n_27 -attr @rip O[4] -pin display2_i I0[4] -pin display3_i O[4]
load net display4_i_n_8 -attr @rip O[23] -pin display3_i I0[23] -pin display4_i O[23]
load net display2_i_n_30 -attr @rip O[1] -pin display1_i I0[1] -pin display2_i O[1]
load net display3_i_n_28 -attr @rip O[3] -pin display2_i I0[3] -pin display3_i O[3]
load net display3_i_n_3 -attr @rip O[28] -pin display2_i I0[28] -pin display3_i O[28]
load net display4_i_n_9 -attr @rip O[22] -pin display3_i I0[22] -pin display4_i O[22]
load net display2_i_n_31 -attr @rip O[0] -pin display1_i I0[0] -pin display2_i O[0]
load net display3_i_n_29 -attr @rip O[2] -pin display2_i I0[2] -pin display3_i O[2]
load net display3_i_n_4 -attr @rip O[27] -pin display2_i I0[27] -pin display3_i O[27]
load net display4_i_n_10 -attr @rip O[21] -pin display3_i I0[21] -pin display4_i O[21]
load net an[0] -attr @rip 0 -port an[0] -pin an_reg[3:0] Q[0]
load net display1_i_n_20 -attr @rip O[11] -pin display0_i I0[11] -pin display1_i O[11]
load net display3_i_n_5 -attr @rip O[26] -pin display2_i I0[26] -pin display3_i O[26]
load net display4_i_n_11 -attr @rip O[20] -pin display3_i I0[20] -pin display4_i O[20]
load net display[1] -attr @rip 1 -pin display_reg[3:0] Q[1] -pin ss1 display[1]
load net parking_slots[4] -attr @rip parking_slots[4] -pin display1_i I1[0] -pin display1_i__0 I1 -port parking_slots[4] -pin parking_slots_available_i A[4]
load net display1_i_n_21 -attr @rip O[10] -pin display0_i I0[10] -pin display1_i O[10]
load net display3_i_n_6 -attr @rip O[25] -pin display2_i I0[25] -pin display3_i O[25]
load net display4_i_n_12 -attr @rip O[19] -pin display3_i I0[19] -pin display4_i O[19]
load net seg[1] -attr @rip seg[1] -port seg[1] -pin ss1 seg[1]
load net <const1> -power -pin an_i I0[3] -pin an_i I0[2] -pin an_i I0[1] -pin an_i I1[3] -pin an_i I1[2] -pin an_i I1[0] -pin an_i I2[3] -pin an_i I2[1] -pin an_i I2[0] -pin an_i I3[2] -pin an_i I3[1] -pin an_i I3[0] -pin an_i__0 I0 -pin display0_i I1[0] -pin display_i I2[0] -pin display_i I3[1] -pin display_i__0 I0[2] -pin display_i__0 I0[1] -pin display_i__0 I1[2] -pin display_i__0 I1[0] -pin display_i__0 I2[2] -pin display_i__0 I3[1] -pin display_i__0 I3[0] -pin display_i__2 I0 -pin enable0_i I1
load net display1_i_n_22 -attr @rip O[9] -pin display0_i I0[9] -pin display1_i O[9]
load net display0 -pin an_i__0 I1 -pin display0_i O -pin display_i__2 I1
netloc display0 1 6 2 1460 370 1750
load net display3_i_n_7 -attr @rip O[24] -pin display2_i I0[24] -pin display3_i O[24]
load net display4_i_n_13 -attr @rip O[18] -pin display3_i I0[18] -pin display4_i O[18]
load net display1_i_n_23 -attr @rip O[8] -pin display0_i I0[8] -pin display1_i O[8]
load net display1 -pin an_i__0 S -pin display1_i__0 O -pin display_i__1 S -pin display_i__2 S
netloc display1 1 6 2 1440 N N
load net display3_i_n_8 -attr @rip O[23] -pin display2_i I0[23] -pin display3_i O[23]
load net display4_i_n_14 -attr @rip O[17] -pin display3_i I0[17] -pin display4_i O[17]
load net parking_slots_available[2] -attr @rip O[2] -port parking_slots_available[2] -pin parking_slots_available_i O[2]
load net display1_i_n_24 -attr @rip O[7] -pin display0_i I0[7] -pin display1_i O[7]
load net display2 -pin display1_i__0 I0 -pin display2_i__0 O
netloc display2 1 5 1 N
load net display3_i_n_9 -attr @rip O[22] -pin display2_i I0[22] -pin display3_i O[22]
load net display4_i_n_15 -attr @rip O[16] -pin display3_i I0[16] -pin display4_i O[16]
load net display4_i_n_20 -attr @rip O[11] -pin display3_i I0[11] -pin display4_i O[11]
load net display_i__0_n_0 -attr @rip O[2] -pin display_i__0 O[2] -pin display_i__1 I1[2]
load net clock -port clock -pin sc1 led
netloc clock 1 0 2 NJ 380 190
load net display1_i_n_25 -attr @rip O[6] -pin display0_i I0[6] -pin display1_i O[6]
load net display3 -pin display2_i__0 I0 -pin display3_i__0 O
netloc display3 1 4 1 N
load net display3_i_n_10 -attr @rip O[21] -pin display2_i I0[21] -pin display3_i O[21]
load net display4_i_n_16 -attr @rip O[15] -pin display3_i I0[15] -pin display4_i O[15]
load net display4_i_n_21 -attr @rip O[10] -pin display3_i I0[10] -pin display4_i O[10]
load net display_i__0_n_1 -attr @rip O[1] -pin display_i__0 O[1] -pin display_i__1 I1[1]
load net display1_i_n_26 -attr @rip O[5] -pin display0_i I0[5] -pin display1_i O[5]
load net display1_i_n_30 -attr @rip O[1] -pin display0_i I0[1] -pin display1_i O[1]
load net display3_i_n_11 -attr @rip O[20] -pin display2_i I0[20] -pin display3_i O[20]
load net display4 -pin display3_i__0 I0 -pin display4_i__0 O
netloc display4 1 3 1 NJ
load net display4_i_n_17 -attr @rip O[14] -pin display3_i I0[14] -pin display4_i O[14]
load net display4_i_n_22 -attr @rip O[9] -pin display3_i I0[9] -pin display4_i O[9]
load net display_i__0_n_2 -attr @rip O[0] -pin display_i__0 O[0] -pin display_i__1 I1[0]
load net display1_i_n_27 -attr @rip O[4] -pin display0_i I0[4] -pin display1_i O[4]
load net display1_i_n_31 -attr @rip O[0] -pin display0_i I0[0] -pin display1_i O[0]
load net display3_i_n_12 -attr @rip O[19] -pin display2_i I0[19] -pin display3_i O[19]
load net display4_i_n_18 -attr @rip O[13] -pin display3_i I0[13] -pin display4_i O[13]
load net display4_i_n_23 -attr @rip O[8] -pin display3_i I0[8] -pin display4_i O[8]
load net display1_i_n_28 -attr @rip O[3] -pin display0_i I0[3] -pin display1_i O[3]
load net display3_i_n_13 -attr @rip O[18] -pin display2_i I0[18] -pin display3_i O[18]
load net display4_i_n_19 -attr @rip O[12] -pin display3_i I0[12] -pin display4_i O[12]
load net display4_i_n_24 -attr @rip O[7] -pin display3_i I0[7] -pin display4_i O[7]
load net enable0[1] -attr @rip O[1] -pin enable0_i O[1] -pin enable_reg[1:0] D[1]
load net display1_i_n_29 -attr @rip O[2] -pin display0_i I0[2] -pin display1_i O[2]
load net display3_i_n_14 -attr @rip O[17] -pin display2_i I0[17] -pin display3_i O[17]
load net display4_i_n_25 -attr @rip O[6] -pin display3_i I0[6] -pin display4_i O[6]
load net enable[0] -attr @rip 0 -pin an_i S[0] -pin display_i S[0] -pin display_i__0 S[0] -pin enable0_i I0[0] -pin enable_reg[1:0] Q[0]
load net seg[4] -attr @rip seg[4] -port seg[4] -pin ss1 seg[4]
load net display3_i_n_15 -attr @rip O[16] -pin display2_i I0[16] -pin display3_i O[16]
load net display4_i_n_26 -attr @rip O[5] -pin display3_i I0[5] -pin display4_i O[5]
load net display3_i_n_16 -attr @rip O[15] -pin display2_i I0[15] -pin display3_i O[15]
load net display4_i_n_27 -attr @rip O[4] -pin display3_i I0[4] -pin display4_i O[4]
load net display3_i_n_17 -attr @rip O[14] -pin display2_i I0[14] -pin display3_i O[14]
load net display4_i_n_28 -attr @rip O[3] -pin display3_i I0[3] -pin display4_i O[3]
load net display2_i_n_20 -attr @rip O[11] -pin display1_i I0[11] -pin display2_i O[11]
load net display3_i_n_18 -attr @rip O[13] -pin display2_i I0[13] -pin display3_i O[13]
load net display4_i_n_29 -attr @rip O[2] -pin display3_i I0[2] -pin display4_i O[2]
load net display[3] -attr @rip 3 -pin display_reg[3:0] Q[3] -pin ss1 display[3]
load net parking_slots[1] -attr @rip parking_slots[1] -pin display4_i I1[0] -pin display4_i__0 I1 -port parking_slots[1] -pin parking_slots_available_i A[1]
load net seg[3] -attr @rip seg[3] -port seg[3] -pin ss1 seg[3]
load net display2_i_n_21 -attr @rip O[10] -pin display1_i I0[10] -pin display2_i O[10]
load net display3_i_n_19 -attr @rip O[12] -pin display2_i I0[12] -pin display3_i O[12]
load net display2_i_n_22 -attr @rip O[9] -pin display1_i I0[9] -pin display2_i O[9]
load net display1_i_n_10 -attr @rip O[21] -pin display0_i I0[21] -pin display1_i O[21]
load net display[0] -attr @rip 0 -pin display_reg[3:0] Q[0] -pin ss1 display[0]
load net display_i__1_n_0 -attr @rip O[3] -pin display_i__1 O[3] -pin display_reg[3:0] D[3]
load net display2_i_n_23 -attr @rip O[8] -pin display1_i I0[8] -pin display2_i O[8]
load net display1_i_n_11 -attr @rip O[20] -pin display0_i I0[20] -pin display1_i O[20]
load net display3_i_n_30 -attr @rip O[1] -pin display2_i I0[1] -pin display3_i O[1]
load net display_i__1_n_1 -attr @rip O[2] -pin display_i__1 O[2] -pin display_reg[3:0] D[2]
load net parking_slots_available[4] -attr @rip O[4] -port parking_slots_available[4] -pin parking_slots_available_i O[4]
load net display2_i_n_24 -attr @rip O[7] -pin display1_i I0[7] -pin display2_i O[7]
load net display1_i_n_12 -attr @rip O[19] -pin display0_i I0[19] -pin display1_i O[19]
load net display3_i_n_31 -attr @rip O[0] -pin display2_i I0[0] -pin display3_i O[0]
load net display_i__1_n_2 -attr @rip O[1] -pin display_i__1 O[1] -pin display_reg[3:0] D[1]
load net parking_slots[0] -attr @rip parking_slots[0] -pin display4_i I0[0] -pin display4_i__0 I0 -port parking_slots[0] -pin parking_slots_available_i A[0]
load net an_i_n_0 -attr @rip O[3] -pin an_i O[3] -pin an_reg[3:0] D[3]
load net display2_i_n_0 -attr @rip O[31] -pin display1_i I0[31] -pin display2_i O[31]
load net display1_i_n_13 -attr @rip O[18] -pin display0_i I0[18] -pin display1_i O[18]
load net display2_i_n_25 -attr @rip O[6] -pin display1_i I0[6] -pin display2_i O[6]
load net display_i__1_n_3 -attr @rip O[0] -pin display_i__1 O[0] -pin display_reg[3:0] D[0]
load net parking_slots_available[1] -attr @rip O[1] -port parking_slots_available[1] -pin parking_slots_available_i O[1]
load net display1_i_n_14 -attr @rip O[17] -pin display0_i I0[17] -pin display1_i O[17]
load net an_i_n_1 -attr @rip O[2] -pin an_i O[2] -pin an_reg[3:0] D[2]
load net display2_i_n_1 -attr @rip O[30] -pin display1_i I0[30] -pin display2_i O[30]
load net display2_i_n_26 -attr @rip O[5] -pin display1_i I0[5] -pin display2_i O[5]
load net seg[6] -attr @rip seg[6] -port seg[6] -pin ss1 seg[6]
load net display1_i_n_15 -attr @rip O[16] -pin display0_i I0[16] -pin display1_i O[16]
load net an_i_n_2 -attr @rip O[1] -pin an_i O[1] -pin an_reg[3:0] D[1]
load net display2_i_n_2 -attr @rip O[29] -pin display1_i I0[29] -pin display2_i O[29]
load net an[3] -attr @rip 3 -port an[3] -pin an_reg[3:0] Q[3]
load net display2_i_n_27 -attr @rip O[4] -pin display1_i I0[4] -pin display2_i O[4]
load net display1_i_n_16 -attr @rip O[15] -pin display0_i I0[15] -pin display1_i O[15]
load net an_i__0_n_0 -pin an_i__0 O -pin an_reg[3:0] CE
netloc an_i__0_n_0 1 8 1 2130
load net an_i_n_3 -attr @rip O[0] -pin an_i O[0] -pin an_reg[3:0] D[0]
load net display2_i_n_28 -attr @rip O[3] -pin display1_i I0[3] -pin display2_i O[3]
load net display2_i_n_3 -attr @rip O[28] -pin display1_i I0[28] -pin display2_i O[28]
load net display4_i_n_30 -attr @rip O[1] -pin display3_i I0[1] -pin display4_i O[1]
load net display1_i_n_17 -attr @rip O[14] -pin display0_i I0[14] -pin display1_i O[14]
load net display2_i_n_29 -attr @rip O[2] -pin display1_i I0[2] -pin display2_i O[2]
load net display2_i_n_4 -attr @rip O[27] -pin display1_i I0[27] -pin display2_i O[27]
load net display4_i_n_31 -attr @rip O[0] -pin display3_i I0[0] -pin display4_i O[0]
load net display1_i_n_18 -attr @rip O[13] -pin display0_i I0[13] -pin display1_i O[13]
load net display2_i_n_5 -attr @rip O[26] -pin display1_i I0[26] -pin display2_i O[26]
load net display1_i_n_19 -attr @rip O[12] -pin display0_i I0[12] -pin display1_i O[12]
load net display2_i_n_6 -attr @rip O[25] -pin display1_i I0[25] -pin display2_i O[25]
load net display2_i_n_7 -attr @rip O[24] -pin display1_i I0[24] -pin display2_i O[24]
load net display2_i_n_8 -attr @rip O[23] -pin display1_i I0[23] -pin display2_i O[23]
load net display_i__2_n_0 -pin display_i__2 O -pin display_reg[3:0] CE
netloc display_i__2_n_0 1 7 1 N
load net enable[1] -attr @rip 1 -pin an_i S[1] -pin display_i S[1] -pin display_i__0 S[1] -pin enable0_i I0[1] -pin enable_reg[1:0] Q[1]
load net parking_slots[3] -attr @rip parking_slots[3] -pin display2_i I1[0] -pin display2_i__0 I1 -port parking_slots[3] -pin parking_slots_available_i A[3]
load net seg[5] -attr @rip seg[5] -port seg[5] -pin ss1 seg[5]
load net display2_i_n_9 -attr @rip O[22] -pin display1_i I0[22] -pin display2_i O[22]
load net display_i_n_0 -attr @rip O[1] -pin display_i O[1] -pin display_i__1 I0[1]
load net seg[0] -attr @rip seg[0] -port seg[0] -pin ss1 seg[0]
load net an[1] -attr @rip 1 -port an[1] -pin an_reg[3:0] Q[1]
load net display2_i_n_10 -attr @rip O[21] -pin display1_i I0[21] -pin display2_i O[21]
load net <const0> -ground -pin an_i I0[0] -pin an_i I1[1] -pin an_i I2[2] -pin an_i I3[3] -pin display0_i I1[31] -pin display0_i I1[30] -pin display0_i I1[29] -pin display0_i I1[28] -pin display0_i I1[27] -pin display0_i I1[26] -pin display0_i I1[25] -pin display0_i I1[24] -pin display0_i I1[23] -pin display0_i I1[22] -pin display0_i I1[21] -pin display0_i I1[20] -pin display0_i I1[19] -pin display0_i I1[18] -pin display0_i I1[17] -pin display0_i I1[16] -pin display0_i I1[15] -pin display0_i I1[14] -pin display0_i I1[13] -pin display0_i I1[12] -pin display0_i I1[11] -pin display0_i I1[10] -pin display0_i I1[9] -pin display0_i I1[8] -pin display0_i I1[7] -pin display0_i I1[6] -pin display0_i I1[5] -pin display0_i I1[4] -pin display0_i I1[3] -pin display0_i I1[2] -pin display0_i I1[1] -pin display1_i I1[31] -pin display1_i I1[30] -pin display1_i I1[29] -pin display1_i I1[28] -pin display1_i I1[27] -pin display1_i I1[26] -pin display1_i I1[25] -pin display1_i I1[24] -pin display1_i I1[23] -pin display1_i I1[22] -pin display1_i I1[21] -pin display1_i I1[20] -pin display1_i I1[19] -pin display1_i I1[18] -pin display1_i I1[17] -pin display1_i I1[16] -pin display1_i I1[15] -pin display1_i I1[14] -pin display1_i I1[13] -pin display1_i I1[12] -pin display1_i I1[11] -pin display1_i I1[10] -pin display1_i I1[9] -pin display1_i I1[8] -pin display1_i I1[7] -pin display1_i I1[6] -pin display1_i I1[5] -pin display1_i I1[4] -pin display1_i I1[3] -pin display1_i I1[2] -pin display1_i I1[1] -pin display2_i I1[31] -pin display2_i I1[30] -pin display2_i I1[29] -pin display2_i I1[28] -pin display2_i I1[27] -pin display2_i I1[26] -pin display2_i I1[25] -pin display2_i I1[24] -pin display2_i I1[23] -pin display2_i I1[22] -pin display2_i I1[21] -pin display2_i I1[20] -pin display2_i I1[19] -pin display2_i I1[18] -pin display2_i I1[17] -pin display2_i I1[16] -pin display2_i I1[15] -pin display2_i I1[14] -pin display2_i I1[13] -pin display2_i I1[12] -pin display2_i I1[11] -pin display2_i I1[10] -pin display2_i I1[9] -pin display2_i I1[8] -pin display2_i I1[7] -pin display2_i I1[6] -pin display2_i I1[5] -pin display2_i I1[4] -pin display2_i I1[3] -pin display2_i I1[2] -pin display2_i I1[1] -pin display3_i I1[31] -pin display3_i I1[30] -pin display3_i I1[29] -pin display3_i I1[28] -pin display3_i I1[27] -pin display3_i I1[26] -pin display3_i I1[25] -pin display3_i I1[24] -pin display3_i I1[23] -pin display3_i I1[22] -pin display3_i I1[21] -pin display3_i I1[20] -pin display3_i I1[19] -pin display3_i I1[18] -pin display3_i I1[17] -pin display3_i I1[16] -pin display3_i I1[15] -pin display3_i I1[14] -pin display3_i I1[13] -pin display3_i I1[12] -pin display3_i I1[11] -pin display3_i I1[10] -pin display3_i I1[9] -pin display3_i I1[8] -pin display3_i I1[7] -pin display3_i I1[6] -pin display3_i I1[5] -pin display3_i I1[4] -pin display3_i I1[3] -pin display3_i I1[2] -pin display3_i I1[1] -pin display4_i I0[31] -pin display4_i I0[30] -pin display4_i I0[29] -pin display4_i I0[28] -pin display4_i I0[27] -pin display4_i I0[26] -pin display4_i I0[25] -pin display4_i I0[24] -pin display4_i I0[23] -pin display4_i I0[22] -pin display4_i I0[21] -pin display4_i I0[20] -pin display4_i I0[19] -pin display4_i I0[18] -pin display4_i I0[17] -pin display4_i I0[16] -pin display4_i I0[15] -pin display4_i I0[14] -pin display4_i I0[13] -pin display4_i I0[12] -pin display4_i I0[11] -pin display4_i I0[10] -pin display4_i I0[9] -pin display4_i I0[8] -pin display4_i I0[7] -pin display4_i I0[6] -pin display4_i I0[5] -pin display4_i I0[4] -pin display4_i I0[3] -pin display4_i I0[2] -pin display4_i I0[1] -pin display4_i I1[31] -pin display4_i I1[30] -pin display4_i I1[29] -pin display4_i I1[28] -pin display4_i I1[27] -pin display4_i I1[26] -pin display4_i I1[25] -pin display4_i I1[24] -pin display4_i I1[23] -pin display4_i I1[22] -pin display4_i I1[21] -pin display4_i I1[20] -pin display4_i I1[19] -pin display4_i I1[18] -pin display4_i I1[17] -pin display4_i I1[16] -pin display4_i I1[15] -pin display4_i I1[14] -pin display4_i I1[13] -pin display4_i I1[12] -pin display4_i I1[11] -pin display4_i I1[10] -pin display4_i I1[9] -pin display4_i I1[8] -pin display4_i I1[7] -pin display4_i I1[6] -pin display4_i I1[5] -pin display4_i I1[4] -pin display4_i I1[3] -pin display4_i I1[2] -pin display4_i I1[1] -pin display_i I0[1] -pin display_i I0[0] -pin display_i I1[1] -pin display_i I1[0] -pin display_i I2[1] -pin display_i I3[0] -pin display_i__0 I0[0] -pin display_i__0 I1[1] -pin display_i__0 I2[1] -pin display_i__0 I2[0] -pin display_i__0 I3[2] -pin display_i__1 I1[3] -pin sc1 clock
load net display1_i_n_0 -attr @rip O[31] -pin display0_i I0[31] -pin display1_i O[31]
load net display[2] -attr @rip 2 -pin display_reg[3:0] Q[2] -pin ss1 display[2]
load net display_i_n_1 -attr @rip O[0] -pin display_i O[0] -pin display_i__1 I0[0]
load net display2_i_n_11 -attr @rip O[20] -pin display1_i I0[20] -pin display2_i O[20]
load net display1_i_n_1 -attr @rip O[30] -pin display0_i I0[30] -pin display1_i O[30]
load net display2_i_n_12 -attr @rip O[19] -pin display1_i I0[19] -pin display2_i O[19]
load net display1_i_n_2 -attr @rip O[29] -pin display0_i I0[29] -pin display1_i O[29]
load net parking_slots[2] -attr @rip parking_slots[2] -pin display3_i I1[0] -pin display3_i__0 I1 -port parking_slots[2] -pin parking_slots_available_i A[2]
load net display2_i_n_13 -attr @rip O[18] -pin display1_i I0[18] -pin display2_i O[18]
load net display1_i_n_3 -attr @rip O[28] -pin display0_i I0[28] -pin display1_i O[28]
load net parking_slots_available[3] -attr @rip O[3] -port parking_slots_available[3] -pin parking_slots_available_i O[3]
load net display2_i_n_14 -attr @rip O[17] -pin display1_i I0[17] -pin display2_i O[17]
load net display1_i_n_4 -attr @rip O[27] -pin display0_i I0[27] -pin display1_i O[27]
load net display4_i_n_0 -attr @rip O[31] -pin display3_i I0[31] -pin display4_i O[31]
load netBundle @parking_slots 5 parking_slots[4] parking_slots[3] parking_slots[2] parking_slots[1] parking_slots[0] -autobundled
netbloc @parking_slots 1 0 9 NJ 460 190 530 410 430 640 440 870 450 1100 460 1420J 350 NJ 350 NJ
load netBundle @display 4 display[3] display[2] display[1] display[0] -autobundled
netbloc @display 1 8 1 NJ
load netBundle @display_i_n_0,display_i_n_1 2 display_i_n_0 display_i_n_1 -autobundled
netbloc @display_i_n_0,display_i_n_1 1 6 1 1440
load netBundle @parking_slots_available 5 parking_slots_available[4] parking_slots_available[3] parking_slots_available[2] parking_slots_available[1] parking_slots_available[0] -autobundled
netbloc @parking_slots_available 1 9 1 NJ
load netBundle @an 4 an[3] an[2] an[1] an[0] -autobundled
netbloc @an 1 9 1 NJ
load netBundle @display2_i_n_0,display2_i_n_1 32 display2_i_n_0 display2_i_n_1 display2_i_n_2 display2_i_n_3 display2_i_n_4 display2_i_n_5 display2_i_n_6 display2_i_n_7 display2_i_n_8 display2_i_n_9 display2_i_n_10 display2_i_n_11 display2_i_n_12 display2_i_n_13 display2_i_n_14 display2_i_n_15 display2_i_n_16 display2_i_n_17 display2_i_n_18 display2_i_n_19 display2_i_n_20 display2_i_n_21 display2_i_n_22 display2_i_n_23 display2_i_n_24 display2_i_n_25 display2_i_n_26 display2_i_n_27 display2_i_n_28 display2_i_n_29 display2_i_n_30 display2_i_n_31 -autobundled
netbloc @display2_i_n_0,display2_i_n_1 1 4 1 N
load netBundle @enable0 2 enable0[1] enable0[0] -autobundled
netbloc @enable0 1 4 1 NJ
load netBundle @display1_i_n_0,display1_i_n_1 32 display1_i_n_0 display1_i_n_1 display1_i_n_2 display1_i_n_3 display1_i_n_4 display1_i_n_5 display1_i_n_6 display1_i_n_7 display1_i_n_8 display1_i_n_9 display1_i_n_10 display1_i_n_11 display1_i_n_12 display1_i_n_13 display1_i_n_14 display1_i_n_15 display1_i_n_16 display1_i_n_17 display1_i_n_18 display1_i_n_19 display1_i_n_20 display1_i_n_21 display1_i_n_22 display1_i_n_23 display1_i_n_24 display1_i_n_25 display1_i_n_26 display1_i_n_27 display1_i_n_28 display1_i_n_29 display1_i_n_30 display1_i_n_31 -autobundled
netbloc @display1_i_n_0,display1_i_n_1 1 5 1 1080
load netBundle @seg 7 seg[6] seg[5] seg[4] seg[3] seg[2] seg[1] seg[0] -autobundled
netbloc @seg 1 9 1 NJ
load netBundle @enable 2 enable[1] enable[0] -autobundled
netbloc @enable 1 3 5 640 170 NJ 170 1080 N NJ 170 NJ
load netBundle @display3_i_n_0,display3_i_n_1 32 display3_i_n_0 display3_i_n_1 display3_i_n_2 display3_i_n_3 display3_i_n_4 display3_i_n_5 display3_i_n_6 display3_i_n_7 display3_i_n_8 display3_i_n_9 display3_i_n_10 display3_i_n_11 display3_i_n_12 display3_i_n_13 display3_i_n_14 display3_i_n_15 display3_i_n_16 display3_i_n_17 display3_i_n_18 display3_i_n_19 display3_i_n_20 display3_i_n_21 display3_i_n_22 display3_i_n_23 display3_i_n_24 display3_i_n_25 display3_i_n_26 display3_i_n_27 display3_i_n_28 display3_i_n_29 display3_i_n_30 display3_i_n_31 -autobundled
netbloc @display3_i_n_0,display3_i_n_1 1 3 1 N
load netBundle @display4_i_n_0,display4_i_n_1 32 display4_i_n_0 display4_i_n_1 display4_i_n_2 display4_i_n_3 display4_i_n_4 display4_i_n_5 display4_i_n_6 display4_i_n_7 display4_i_n_8 display4_i_n_9 display4_i_n_10 display4_i_n_11 display4_i_n_12 display4_i_n_13 display4_i_n_14 display4_i_n_15 display4_i_n_16 display4_i_n_17 display4_i_n_18 display4_i_n_19 display4_i_n_20 display4_i_n_21 display4_i_n_22 display4_i_n_23 display4_i_n_24 display4_i_n_25 display4_i_n_26 display4_i_n_27 display4_i_n_28 display4_i_n_29 display4_i_n_30 display4_i_n_31 -autobundled
netbloc @display4_i_n_0,display4_i_n_1 1 2 1 NJ
load netBundle @an_i_n_0,an_i_n_1,an_i_n_2 4 an_i_n_0 an_i_n_1 an_i_n_2 an_i_n_3 -autobundled
netbloc @an_i_n_0,an_i_n_1,an_i_n_2 1 8 1 2110
load netBundle @display_i__0_n_0 3 display_i__0_n_0 display_i__0_n_1 display_i__0_n_2 -autobundled
netbloc @display_i__0_n_0 1 6 1 1440J
load netBundle @display_i__1_n_0 4 display_i__1_n_0 display_i__1_n_1 display_i__1_n_2 display_i__1_n_3 -autobundled
netbloc @display_i__1_n_0 1 7 1 1730
levelinfo -pg 1 0 80 290 510 740 950 1290 1600 1980 2230 2390 -top 0 -bot 600
show
fullfit
#
# initialize ictrl to current module parking_system work:parking_system:NOFILE
ictrl init topinfo |
ictrl layer glayer install
ictrl layer glayer config ibundle 1
ictrl layer glayer config nbundle 0
ictrl layer glayer config pbundle 0
ictrl layer glayer config cache 1
