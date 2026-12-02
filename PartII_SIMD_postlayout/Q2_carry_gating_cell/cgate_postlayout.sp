** cgate_postlayout.sp - the carry-gating cell EXTRACTED FROM cgate.mag (with parasitic caps).
** CGATE_PL has the same pins as CGATE in simd_cells.sp (COUT0 MODE CIN1, global vdd/gnd).
.subckt CGATE_PL COUT0 MODE CIN1
XL COUT0 MODE CIN1 vdd gnd cgate_layout
.ends CGATE_PL


.subckt inv_layout A Y VDD GND
M1000 Y A GND Gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=2.7u as=0.405p ps=2.7u
M1001 Y A VDD VDD CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=4.5u as=0.81p ps=4.5u
C0 Y A 0.06fF
C1 VDD Y 0.25fF
C2 Y GND 0.10fF
C3 VDD A 0.06fF
C4 GND Gnd 0.19fF
C5 Y Gnd 0.14fF
C6 A Gnd 0.27fF
C7 VDD Gnd 0.02fF
.ends

.subckt and2_layout A B Y VDD GND
M1000 Y nx GND Gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=2.7u as=1.215p ps=7.2u
M1001 Y nx VDD VDD CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=4.5u as=2.43p ps=13.5u
M1002 nx B VDD VDD CMOSP w=1.8u l=0.18u
+  ad=0.972p pd=4.68u as=0p ps=0u
M1003 VDD A nx VDD CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1004 a_7_10# B GND Gnd CMOSN w=1.8u l=0.18u
+  ad=0.972p pd=4.68u as=0p ps=0u
M1005 nx A a_7_10# Gnd CMOSN w=1.8u l=0.18u
+  ad=0.81p pd=4.5u as=0p ps=0u
C0 VDD Y 0.25fF
C1 nx GND 0.25fF
C2 nx A 0.22fF
C3 GND B 0.05fF
C4 A B 0.18fF
C5 GND Y 0.10fF
C6 VDD A 0.06fF
C7 VDD nx 0.50fF
C8 nx Y 0.05fF
C9 VDD B 0.06fF
C10 nx Gnd 0.43fF
C11 GND Gnd 0.25fF
C12 Y Gnd 0.17fF
C13 A Gnd 0.32fF
C14 B Gnd 0.31fF
C15 VDD Gnd 0.02fF
.ends

.subckt cgate_layout COUT0 MODE CIN1 VDD GND
XXIM MODE MODEB VDD GND inv_layout
XXAG COUT0 MODEB CIN1 VDD GND and2_layout
C0 VDD MODEB -0.00fF
C1 MODEB GND -0.00fF
C2 CIN1 0 0.01fF
C3 COUT0 0 0.01fF
C4 MODEB 0 0.46fF
C5 GND 0 0.29fF
C6 MODE 0 0.01fF
C7 VDD 0 0.29fF
.ends

