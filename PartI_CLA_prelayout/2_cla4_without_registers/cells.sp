* =====================================================================
* cells.sp  -  Standard cell library for the 4-bit CLA (180 nm, VDD = 1.8 V)
* Unit inverter = spec's reference inverter: Wp/Wn = 20λ/10λ, L = 2λ
* Device names match the transistor-level schematics (MP1, MN1, ...)
* Requires: .global vdd gnd   and   TSMC_180nm.txt included before this file
* Diffusion geometry (same convention as the course example):
*   AS = AD = 5λ·W ,  PS = PD = 10λ + 2W
* =====================================================================
.param LAMBDA = 0.09u
.param LCH    = {2*LAMBDA}
.param WN1    = {10*LAMBDA}     $ unit nMOS
.param WP1    = {20*LAMBDA}     $ unit pMOS
.param WN2    = {20*LAMBDA}     $ nMOS in 2-high series stack (NAND2)
.param WP2    = {40*LAMBDA}     $ pMOS in 2-high series stack (NOR2)
.param WN3    = {30*LAMBDA}     $ DFF stage-2 nMOS stack (sized up to remove the stage-3 race glitch)

* ---------------------------------------------------------------------
* AND2 = NAND2 + INV   (6T)      Y = A·B
*   NAND2 : MP1 || MP2 (Wp = 20λ),  MN1 - MN2 series (Wn = 20λ)
*   INV   : MP3 (20λ), MN3 (10λ)
* ---------------------------------------------------------------------
.subckt AND2 A B Y
* NAND2 -> node nx
MP1  nx  A  vdd vdd CMOSP W={WP1} L={LCH}
+ AS={5*WP1*LAMBDA} PS={10*LAMBDA+2*WP1} AD={5*WP1*LAMBDA} PD={10*LAMBDA+2*WP1}
MP2  nx  B  vdd vdd CMOSP W={WP1} L={LCH}
+ AS={5*WP1*LAMBDA} PS={10*LAMBDA+2*WP1} AD={5*WP1*LAMBDA} PD={10*LAMBDA+2*WP1}
MN1  nx  A  n1  gnd CMOSN W={WN2} L={LCH}
+ AS={5*WN2*LAMBDA} PS={10*LAMBDA+2*WN2} AD={5*WN2*LAMBDA} PD={10*LAMBDA+2*WN2}
MN2  n1  B  gnd gnd CMOSN W={WN2} L={LCH}
+ AS={5*WN2*LAMBDA} PS={10*LAMBDA+2*WN2} AD={5*WN2*LAMBDA} PD={10*LAMBDA+2*WN2}
* output inverter
MP3  Y   nx vdd vdd CMOSP W={WP1} L={LCH}
+ AS={5*WP1*LAMBDA} PS={10*LAMBDA+2*WP1} AD={5*WP1*LAMBDA} PD={10*LAMBDA+2*WP1}
MN3  Y   nx gnd gnd CMOSN W={WN1} L={LCH}
+ AS={5*WN1*LAMBDA} PS={10*LAMBDA+2*WN1} AD={5*WN1*LAMBDA} PD={10*LAMBDA+2*WN1}
.ends AND2

* ---------------------------------------------------------------------
* OR2 = NOR2 + INV   (6T)      Y = A + B
*   NOR2 : MP1 - MP2 series (Wp = 40λ),  MN1 || MN2 (Wn = 10λ)
*   INV  : MP3 (20λ), MN3 (10λ)
* ---------------------------------------------------------------------
.subckt OR2 A B Y
* NOR2 -> node nx
MP1  p1  A  vdd vdd CMOSP W={WP2} L={LCH}
+ AS={5*WP2*LAMBDA} PS={10*LAMBDA+2*WP2} AD={5*WP2*LAMBDA} PD={10*LAMBDA+2*WP2}
MP2  nx  B  p1  vdd CMOSP W={WP2} L={LCH}
+ AS={5*WP2*LAMBDA} PS={10*LAMBDA+2*WP2} AD={5*WP2*LAMBDA} PD={10*LAMBDA+2*WP2}
MN1  nx  A  gnd gnd CMOSN W={WN1} L={LCH}
+ AS={5*WN1*LAMBDA} PS={10*LAMBDA+2*WN1} AD={5*WN1*LAMBDA} PD={10*LAMBDA+2*WN1}
MN2  nx  B  gnd gnd CMOSN W={WN1} L={LCH}
+ AS={5*WN1*LAMBDA} PS={10*LAMBDA+2*WN1} AD={5*WN1*LAMBDA} PD={10*LAMBDA+2*WN1}
* output inverter
MP3  Y   nx vdd vdd CMOSP W={WP1} L={LCH}
+ AS={5*WP1*LAMBDA} PS={10*LAMBDA+2*WP1} AD={5*WP1*LAMBDA} PD={10*LAMBDA+2*WP1}
MN3  Y   nx gnd gnd CMOSN W={WN1} L={LCH}
+ AS={5*WN1*LAMBDA} PS={10*LAMBDA+2*WN1} AD={5*WN1*LAMBDA} PD={10*LAMBDA+2*WN1}
.ends OR2

* ---------------------------------------------------------------------
* XOR = TG-XNOR + output INV   (10T)      Y = A xor B
*   INV1 : A -> An            INV2 : B -> Bn
*   TG1  : passes A  to X when B = 1   (MN4 gate B,  MP4 gate Bn)
*   TG2  : passes An to X when B = 0   (MN5 gate Bn, MP5 gate B)
*   X = A xnor B ;  INV3 : X -> Y
*   A = pass (data) input, B = control input
* ---------------------------------------------------------------------
.subckt XOR2 A B Y
* INV1 : An = not A
MP1  An  A  vdd vdd CMOSP W={WP1} L={LCH}
+ AS={5*WP1*LAMBDA} PS={10*LAMBDA+2*WP1} AD={5*WP1*LAMBDA} PD={10*LAMBDA+2*WP1}
MN1  An  A  gnd gnd CMOSN W={WN1} L={LCH}
+ AS={5*WN1*LAMBDA} PS={10*LAMBDA+2*WN1} AD={5*WN1*LAMBDA} PD={10*LAMBDA+2*WN1}
* INV2 : Bn = not B
MP2  Bn  B  vdd vdd CMOSP W={WP1} L={LCH}
+ AS={5*WP1*LAMBDA} PS={10*LAMBDA+2*WP1} AD={5*WP1*LAMBDA} PD={10*LAMBDA+2*WP1}
MN2  Bn  B  gnd gnd CMOSN W={WN1} L={LCH}
+ AS={5*WN1*LAMBDA} PS={10*LAMBDA+2*WN1} AD={5*WN1*LAMBDA} PD={10*LAMBDA+2*WN1}
* TG1 : A -> X  (on when B = 1)
MN4  X   B  A   gnd CMOSN W={WN1} L={LCH}
+ AS={5*WN1*LAMBDA} PS={10*LAMBDA+2*WN1} AD={5*WN1*LAMBDA} PD={10*LAMBDA+2*WN1}
MP4  X   Bn A   vdd CMOSP W={WP1} L={LCH}
+ AS={5*WP1*LAMBDA} PS={10*LAMBDA+2*WP1} AD={5*WP1*LAMBDA} PD={10*LAMBDA+2*WP1}
* TG2 : An -> X  (on when B = 0)
MN5  X   Bn An  gnd CMOSN W={WN1} L={LCH}
+ AS={5*WN1*LAMBDA} PS={10*LAMBDA+2*WN1} AD={5*WN1*LAMBDA} PD={10*LAMBDA+2*WN1}
MP5  X   B  An  vdd CMOSP W={WP1} L={LCH}
+ AS={5*WP1*LAMBDA} PS={10*LAMBDA+2*WP1} AD={5*WP1*LAMBDA} PD={10*LAMBDA+2*WP1}
* INV3 : Y = not X
MP3  Y   X  vdd vdd CMOSP W={WP1} L={LCH}
+ AS={5*WP1*LAMBDA} PS={10*LAMBDA+2*WP1} AD={5*WP1*LAMBDA} PD={10*LAMBDA+2*WP1}
MN3  Y   X  gnd gnd CMOSN W={WN1} L={LCH}
+ AS={5*WN1*LAMBDA} PS={10*LAMBDA+2*WN1} AD={5*WN1*LAMBDA} PD={10*LAMBDA+2*WN1}
.ends XOR2

* ---------------------------------------------------------------------
* INV  (2T)  -  also used as the spec's 20λ/10λ load inverter
* ---------------------------------------------------------------------
.subckt INV A Y
MP  Y A vdd vdd CMOSP W={WP1} L={LCH}
+ AS={5*WP1*LAMBDA} PS={10*LAMBDA+2*WP1} AD={5*WP1*LAMBDA} PD={10*LAMBDA+2*WP1}
MN  Y A gnd gnd CMOSN W={WN1} L={LCH}
+ AS={5*WN1*LAMBDA} PS={10*LAMBDA+2*WN1} AD={5*WN1*LAMBDA} PD={10*LAMBDA+2*WN1}
.ends INV

* ---------------------------------------------------------------------
* DFF  -  positive-edge TSPC D flip-flop (11T), single clock CLK
*   Stage 1 (clocked input): VDD-MP1(D)-MP2(CLK)-X-MN1(D)-GND      CLK=0: X = not D
*   Stage 2 (precharge)    : VDD-MP3(CLK)-Y-MN2(X)-MN3(CLK)-GND    CLK=0: Y = 1, CLK=1: Y = not X
*   Stage 3 (evaluate)     : VDD-MP4(Y)-Z-MN4(CLK)-MN5(Y)-GND      CLK=1: Z = not Y
*   Stage 4 (output INV)   : MP5/MN6                                Q = not Z = D (sampled at CLK rise)
*   Sizing: MP1/MP2 40λ | MP3 20λ, MN2/MN3 30λ | MP4 20λ, MN4/MN5 10λ | MP5/MN6 20λ/10λ
*   Stage 2 is made stronger than stage 3 so Y discharges before Z can be pulled low
*   at the clock edge (otherwise Q glitches ~0.5 V when it should stay at 0).
* ---------------------------------------------------------------------
.subckt DFF D CLK Q
* stage 1
MP1  s1  D   vdd vdd CMOSP W={WP2} L={LCH}
+ AS={5*WP2*LAMBDA} PS={10*LAMBDA+2*WP2} AD={5*WP2*LAMBDA} PD={10*LAMBDA+2*WP2}
MP2  X   CLK s1  vdd CMOSP W={WP2} L={LCH}
+ AS={5*WP2*LAMBDA} PS={10*LAMBDA+2*WP2} AD={5*WP2*LAMBDA} PD={10*LAMBDA+2*WP2}
MN1  X   D   gnd gnd CMOSN W={WN1} L={LCH}
+ AS={5*WN1*LAMBDA} PS={10*LAMBDA+2*WN1} AD={5*WN1*LAMBDA} PD={10*LAMBDA+2*WN1}
* stage 2
MP3  Y   CLK vdd vdd CMOSP W={WP1} L={LCH}
+ AS={5*WP1*LAMBDA} PS={10*LAMBDA+2*WP1} AD={5*WP1*LAMBDA} PD={10*LAMBDA+2*WP1}
MN2  Y   X   s2  gnd CMOSN W={WN3} L={LCH}
+ AS={5*WN3*LAMBDA} PS={10*LAMBDA+2*WN3} AD={5*WN3*LAMBDA} PD={10*LAMBDA+2*WN3}
MN3  s2  CLK gnd gnd CMOSN W={WN3} L={LCH}
+ AS={5*WN3*LAMBDA} PS={10*LAMBDA+2*WN3} AD={5*WN3*LAMBDA} PD={10*LAMBDA+2*WN3}
* stage 3
MP4  Z   Y   vdd vdd CMOSP W={WP1} L={LCH}
+ AS={5*WP1*LAMBDA} PS={10*LAMBDA+2*WP1} AD={5*WP1*LAMBDA} PD={10*LAMBDA+2*WP1}
MN4  Z   CLK s3  gnd CMOSN W={WN1} L={LCH}
+ AS={5*WN1*LAMBDA} PS={10*LAMBDA+2*WN1} AD={5*WN1*LAMBDA} PD={10*LAMBDA+2*WN1}
MN5  s3  Y   gnd gnd CMOSN W={WN1} L={LCH}
+ AS={5*WN1*LAMBDA} PS={10*LAMBDA+2*WN1} AD={5*WN1*LAMBDA} PD={10*LAMBDA+2*WN1}
* stage 4 : output inverter
MP5  Q   Z   vdd vdd CMOSP W={WP1} L={LCH}
+ AS={5*WP1*LAMBDA} PS={10*LAMBDA+2*WP1} AD={5*WP1*LAMBDA} PD={10*LAMBDA+2*WP1}
MN6  Q   Z   gnd gnd CMOSN W={WN1} L={LCH}
+ AS={5*WN1*LAMBDA} PS={10*LAMBDA+2*WN1} AD={5*WN1*LAMBDA} PD={10*LAMBDA+2*WN1}
.ends DFF

* ---------------------------------------------------------------------
* DFFX - same TSPC flip-flop, but with a K-times stronger output inverter (default K = 2)
*        used for the C0 input register, whose Q drives 4 AND2 + 1 XOR2 inside the CLA.
*        K = 2 cut its loaded clock-to-Q from ~210 ps to ~176 ps; larger K over-loads node Z.
*   Stage 1 (clocked input): VDD-MP1(D)-MP2(CLK)-X-MN1(D)-GND      CLK=0: X = not D
*   Stage 2 (precharge)    : VDD-MP3(CLK)-Y-MN2(X)-MN3(CLK)-GND    CLK=0: Y = 1, CLK=1: Y = not X
*   Stage 3 (evaluate)     : VDD-MP4(Y)-Z-MN4(CLK)-MN5(Y)-GND      CLK=1: Z = not Y
*   Stage 4 (output INV)   : MP5/MN6                                Q = not Z = D (sampled at CLK rise)
*   Sizing: MP1/MP2 40λ | MP3 20λ, MN2/MN3 30λ | MP4 20λ, MN4/MN5 10λ | MP5/MN6 20λ/10λ
*   Stage 2 is made stronger than stage 3 so Y discharges before Z can be pulled low
*   at the clock edge (otherwise Q glitches ~0.5 V when it should stay at 0).
* ---------------------------------------------------------------------
.subckt DFFX D CLK Q K=2
* stage 1
MP1  s1  D   vdd vdd CMOSP W={WP2} L={LCH}
+ AS={5*WP2*LAMBDA} PS={10*LAMBDA+2*WP2} AD={5*WP2*LAMBDA} PD={10*LAMBDA+2*WP2}
MP2  X   CLK s1  vdd CMOSP W={WP2} L={LCH}
+ AS={5*WP2*LAMBDA} PS={10*LAMBDA+2*WP2} AD={5*WP2*LAMBDA} PD={10*LAMBDA+2*WP2}
MN1  X   D   gnd gnd CMOSN W={WN1} L={LCH}
+ AS={5*WN1*LAMBDA} PS={10*LAMBDA+2*WN1} AD={5*WN1*LAMBDA} PD={10*LAMBDA+2*WN1}
* stage 2
MP3  Y   CLK vdd vdd CMOSP W={WP1} L={LCH}
+ AS={5*WP1*LAMBDA} PS={10*LAMBDA+2*WP1} AD={5*WP1*LAMBDA} PD={10*LAMBDA+2*WP1}
MN2  Y   X   s2  gnd CMOSN W={WN3} L={LCH}
+ AS={5*WN3*LAMBDA} PS={10*LAMBDA+2*WN3} AD={5*WN3*LAMBDA} PD={10*LAMBDA+2*WN3}
MN3  s2  CLK gnd gnd CMOSN W={WN3} L={LCH}
+ AS={5*WN3*LAMBDA} PS={10*LAMBDA+2*WN3} AD={5*WN3*LAMBDA} PD={10*LAMBDA+2*WN3}
* stage 3
MP4  Z   Y   vdd vdd CMOSP W={WP1} L={LCH}
+ AS={5*WP1*LAMBDA} PS={10*LAMBDA+2*WP1} AD={5*WP1*LAMBDA} PD={10*LAMBDA+2*WP1}
MN4  Z   CLK s3  gnd CMOSN W={WN1} L={LCH}
+ AS={5*WN1*LAMBDA} PS={10*LAMBDA+2*WN1} AD={5*WN1*LAMBDA} PD={10*LAMBDA+2*WN1}
MN5  s3  Y   gnd gnd CMOSN W={WN1} L={LCH}
+ AS={5*WN1*LAMBDA} PS={10*LAMBDA+2*WN1} AD={5*WN1*LAMBDA} PD={10*LAMBDA+2*WN1}
* stage 4 : output inverter
MP5  Q   Z   vdd vdd CMOSP W={(K*WP1)} L={LCH}
+ AS={5*(K*WP1)*LAMBDA} PS={10*LAMBDA+2*(K*WP1)} AD={5*(K*WP1)*LAMBDA} PD={10*LAMBDA+2*(K*WP1)}
MN6  Q   Z   gnd gnd CMOSN W={(K*WN1)} L={LCH}
+ AS={5*(K*WN1)*LAMBDA} PS={10*LAMBDA+2*(K*WN1)} AD={5*(K*WN1)*LAMBDA} PD={10*LAMBDA+2*(K*WN1)}
.ends DFFX

* =====================================================================
* CLA4  -  4-bit carry look-ahead adder built from the cells above
*   Structure follows CLA_overall_gate_diagram (2-input gates only):
*     g_i = A_i·B_i (AND2),  p_i = A_i xor B_i (XOR2)
*     each product term = chain of AND2, C0 always the LAST literal
*     each carry       = chain of OR2,  the C0 term always enters LAST
*     S_i = C_i xor p_i  (XOR2 with C_i on the pass input A, p_i on control input B)
*   Gate count: 24 AND2, 10 OR2, 8 XOR2
* =====================================================================
.subckt CLA4 A0 A1 A2 A3 B0 B1 B2 B3 C0 S0 S1 S2 S3 C4
* ---------- propagate / generate ----------
XG0 A0 B0 g0 AND2
XG1 A1 B1 g1 AND2
XG2 A2 B2 g2 AND2
XG3 A3 B3 g3 AND2
XP0 A0 B0 p0 XOR2
XP1 A1 B1 p1 XOR2
XP2 A2 B2 p2 XOR2
XP3 A3 B3 p3 XOR2

* ---------- C1 = g0 + p0C0 ----------
XA1_1  p0 C0      t1_1  AND2
XO1_1  g0 t1_1    C1    OR2

* ---------- C2 = g1 + p1g0 + p1p0C0 ----------
XA2_1  p1 g0      t2_1  AND2
XA2_2a p1 p0      t2_2a AND2
XA2_2b t2_2a C0   t2_2  AND2
XO2_1  g1 t2_1    o2_1  OR2
XO2_2  o2_1 t2_2  C2    OR2

* ---------- C3 = g2 + p2g1 + p2p1g0 + p2p1p0C0 ----------
XA3_1  p2 g1      t3_1  AND2
XA3_2a p2 p1      t3_2a AND2
XA3_2b t3_2a g0   t3_2  AND2
XA3_3a p2 p1      t3_3a AND2
XA3_3b t3_3a p0   t3_3b AND2
XA3_3c t3_3b C0   t3_3  AND2
XO3_1  g2 t3_1    o3_1  OR2
XO3_2  o3_1 t3_2  o3_2  OR2
XO3_3  o3_2 t3_3  C3    OR2

* ---------- C4 = g3 + p3g2 + p3p2g1 + p3p2p1g0 + p3p2p1p0C0 ----------
XA4_1  p3 g2      t4_1  AND2
XA4_2a p3 p2      t4_2a AND2
XA4_2b t4_2a g1   t4_2  AND2
XA4_3a p3 p2      t4_3a AND2
XA4_3b t4_3a p1   t4_3b AND2
XA4_3c t4_3b g0   t4_3  AND2
XA4_4a p3 p2      t4_4a AND2
XA4_4b t4_4a p1   t4_4b AND2
XA4_4c t4_4b p0   t4_4c AND2
XA4_4d t4_4c C0   t4_4  AND2
XO4_1  g3 t4_1    o4_1  OR2
XO4_2  o4_1 t4_2  o4_2  OR2
XO4_3  o4_2 t4_3  o4_3  OR2
XO4_4  o4_3 t4_4  C4    OR2

* ---------- sum bits:  S_i = C_i xor p_i ----------
XS0 C0 p0 S0 XOR2
XS1 C1 p1 S1 XOR2
XS2 C2 p2 S2 XOR2
XS3 C3 p3 S3 XOR2
.ends CLA4
