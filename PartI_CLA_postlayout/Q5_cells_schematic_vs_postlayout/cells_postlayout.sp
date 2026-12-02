** cells_postlayout.sp  -  post-layout versions of the cells in cells.sp (same pins), each one the netlist
** EXTRACTED FROM ITS MAGIC LAYOUT (1_magic_layout/<cell>.mag, extracted with parasitic caps).
** Include it TOGETHER with cells.sp. The post-layout cells are called INV_PL, AND2_PL, OR2_PL,
** XOR2_PL, DFF_PL, DFFX_PL (same pins as INV, AND2, ... in cells.sp), so a testbench can use the
** extracted cell as the circuit under test and keep the schematic INV as the spec load.
**
** Each _PL cell is a thin wrapper around the extracted cell (inv_layout, ...).
** The extracted cells have explicit VDD/GND pins; the wrapper ties them to the global vdd/gnd,
** exactly like cells.sp does.  ("_layout" is added because ngspice ignores case, so "and2" from
** MAGIC would otherwise clash with "AND2".)

.subckt INV_PL A Y
XL A Y vdd gnd inv_layout
.ends INV_PL
.subckt AND2_PL A B Y
XL A B Y vdd gnd and2_layout
.ends AND2_PL
.subckt OR2_PL A B Y
XL A B Y vdd gnd or2_layout
.ends OR2_PL
.subckt XOR2_PL A B Y
XL A B Y vdd gnd xor2_layout
.ends XOR2_PL
.subckt DFF_PL D CLK Q
XL D CLK Q vdd gnd dff_layout
.ends DFF_PL
.subckt DFFX_PL D CLK Q
XL D CLK Q vdd gnd dffx_layout
.ends DFFX_PL

** ===================== extracted netlists (from MAGIC) =====================
** ---- inv.mag ----


.subckt inv_layout A Y VDD GND
M1000 Y A GND Gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=2.7u as=0.405p ps=2.7u
M1001 Y A VDD VDD CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=4.5u as=0.81p ps=4.5u
C0 Y GND 0.10fF
C1 A Y 0.06fF
C2 A VDD 0.06fF
C3 VDD Y 0.25fF
C4 GND Gnd 0.19fF
C5 Y Gnd 0.14fF
C6 A Gnd 0.27fF
C7 VDD Gnd 0.02fF
.ends

** ---- and2.mag ----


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
C0 GND nx 0.25fF
C1 GND Y 0.10fF
C2 B A 0.18fF
C3 nx Y 0.05fF
C4 GND B 0.05fF
C5 VDD nx 0.50fF
C6 VDD Y 0.25fF
C7 nx A 0.22fF
C8 VDD B 0.06fF
C9 VDD A 0.06fF
C10 nx Gnd 0.43fF
C11 GND Gnd 0.25fF
C12 Y Gnd 0.17fF
C13 A Gnd 0.32fF
C14 B Gnd 0.31fF
C15 VDD Gnd 0.02fF
.ends

** ---- or2.mag ----


.subckt or2_layout A B Y VDD GND
M1000 Y nx VDD VDD CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=4.5u as=2.43p ps=12.6u
M1001 a_7_70# A VDD VDD CMOSP w=3.6u l=0.18u
+  ad=1.944p pd=8.28u as=0p ps=0u
M1002 Y nx GND Gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=2.7u as=1.215p ps=8.1u
M1003 nx B a_7_70# VDD CMOSP w=3.6u l=0.18u
+  ad=1.62p pd=8.1u as=0p ps=0u
M1004 nx A GND Gnd CMOSN w=0.9u l=0.18u
+  ad=0.486p pd=2.88u as=0p ps=0u
M1005 GND B nx Gnd CMOSN w=0.9u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
C0 A VDD 0.06fF
C1 VDD Y 0.25fF
C2 A B 0.21fF
C3 B GND 0.05fF
C4 Y GND 0.14fF
C5 nx VDD 0.54fF
C6 nx B 0.25fF
C7 nx Y 0.05fF
C8 nx GND 0.25fF
C9 VDD B 0.06fF
C10 nx Gnd 0.42fF
C11 GND Gnd 0.23fF
C12 Y Gnd 0.20fF
C13 B Gnd 0.38fF
C14 A Gnd 0.37fF
C15 VDD Gnd 0.02fF
.ends

** ---- xor2.mag ----


.subckt xor2_layout A B Y VDD GND
M1000 X B A Gnd CMOSN w=0.9u l=0.18u
+  ad=0.486p pd=2.88u as=0.405p ps=2.7u
M1001 An B X VDD CMOSP w=1.8u l=0.18u
+  ad=0.972p pd=4.68u as=0.972p ps=4.68u
M1002 Bn B VDD VDD CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=4.5u as=2.43p ps=13.5u
M1003 Y X VDD VDD CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=4.5u as=0p ps=0u
M1004 An Bn X Gnd CMOSN w=0.9u l=0.18u
+  ad=0.486p pd=2.88u as=0p ps=0u
M1005 Bn B GND Gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=2.7u as=1.215p ps=8.1u
M1006 VDD A An VDD CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1007 Y X GND Gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=2.7u as=0p ps=0u
M1008 X Bn A VDD CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=0.81p ps=4.5u
M1009 GND A An Gnd CMOSN w=0.9u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
C0 X An 0.59fF
C1 A B 0.02fF
C2 VDD Y 0.25fF
C3 GND Bn 0.18fF
C4 VDD B 0.59fF
C5 A X 0.70fF
C6 GND An 0.10fF
C7 VDD X 0.29fF
C8 Y X 0.06fF
C9 A GND 0.05fF
C10 A Bn 0.67fF
C11 A An 0.14fF
C12 VDD Bn 0.47fF
C13 GND Y 0.10fF
C14 VDD An 0.23fF
C15 B Bn 0.53fF
C16 Bn X 0.05fF
C17 A VDD 0.11fF
C18 An Gnd 0.05fF
C19 X Gnd 0.30fF
C20 Bn Gnd 0.22fF
C21 GND Gnd 0.62fF
C22 Y Gnd 0.13fF
C23 A Gnd 0.49fF
C24 B Gnd 0.06fF
C25 VDD Gnd 0.45fF
.ends

** ---- dff.mag ----


.subckt dff_layout D CLK Q VDD GND
M1000 GND CLK a_31_16# Gnd CMOSN w=2.7u l=0.18u
+  ad=2.43p pd=14.4u as=1.458p ps=6.48u
M1001 X D GND Gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=2.7u as=0p ps=0u
M1002 a_55_36# Y GND Gnd CMOSN w=0.9u l=0.18u
+  ad=0.486p pd=2.88u as=0p ps=0u
M1003 a_7_70# D VDD VDD CMOSP w=3.6u l=0.18u
+  ad=1.944p pd=8.28u as=4.05p ps=21.6u
M1004 Q Z GND Gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=2.7u as=0p ps=0u
M1005 Z Y VDD VDD CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=4.5u as=0p ps=0u
M1006 X CLK a_7_70# VDD CMOSP w=3.6u l=0.18u
+  ad=1.62p pd=8.1u as=0p ps=0u
M1007 Z CLK a_55_36# Gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=2.7u as=0p ps=0u
M1008 a_31_16# X Y Gnd CMOSN w=2.7u l=0.18u
+  ad=0p pd=0u as=1.215p ps=6.3u
M1009 Q Z VDD VDD CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=4.5u as=0p ps=0u
M1010 VDD CLK Y VDD CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=0.81p ps=4.5u
C0 VDD CLK 0.62fF
C1 X GND 0.10fF
C2 VDD Q 0.25fF
C3 Z Q 0.05fF
C4 VDD Z 0.31fF
C5 D CLK 0.02fF
C6 Y GND 0.11fF
C7 Y X 0.20fF
C8 CLK GND 0.15fF
C9 CLK X 0.06fF
C10 D VDD 0.19fF
C11 Q GND 0.10fF
C12 Z GND 0.10fF
C13 VDD X 0.06fF
C14 Y CLK 0.10fF
C15 VDD Y 0.31fF
C16 Z Gnd 0.28fF
C17 Y Gnd 0.31fF
C18 X Gnd 0.26fF
C19 GND Gnd 0.72fF
C20 Q Gnd 0.14fF
C21 D Gnd 0.20fF
C22 CLK Gnd 0.09fF
C23 VDD Gnd 0.54fF
.ends

** ---- dffx.mag ----


.subckt dffx_layout D CLK Q VDD GND
M1000 GND CLK a_31_16# Gnd CMOSN w=2.7u l=0.18u
+  ad=2.835p pd=16.2u as=1.458p ps=6.48u
M1001 X D GND Gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=2.7u as=0p ps=0u
M1002 a_55_36# Y GND Gnd CMOSN w=0.9u l=0.18u
+  ad=0.486p pd=2.88u as=0p ps=0u
M1003 a_7_70# D VDD VDD CMOSP w=3.6u l=0.18u
+  ad=1.944p pd=8.28u as=4.86p ps=25.2u
M1004 Z Y VDD VDD CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=4.5u as=0p ps=0u
M1005 X CLK a_7_70# VDD CMOSP w=3.6u l=0.18u
+  ad=1.62p pd=8.1u as=0p ps=0u
M1006 Z CLK a_55_36# Gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=2.7u as=0p ps=0u
M1007 a_31_16# X Y Gnd CMOSN w=2.7u l=0.18u
+  ad=0p pd=0u as=1.215p ps=6.3u
M1008 Q Z VDD VDD CMOSP w=3.6u l=0.18u
+  ad=1.62p pd=8.1u as=0p ps=0u
M1009 VDD CLK Y VDD CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=0.81p ps=4.5u
M1010 Q Z GND Gnd CMOSN w=1.8u l=0.18u
+  ad=0.81p pd=4.5u as=0p ps=0u
C0 VDD CLK 0.62fF
C1 Y CLK 0.10fF
C2 X GND 0.10fF
C3 VDD Q 0.48fF
C4 VDD Y 0.31fF
C5 D CLK 0.02fF
C6 Z GND 0.10fF
C7 CLK GND 0.15fF
C8 CLK X 0.06fF
C9 D VDD 0.19fF
C10 Q GND 0.21fF
C11 Y GND 0.11fF
C12 VDD X 0.06fF
C13 Y X 0.20fF
C14 Z Q 0.05fF
C15 VDD Z 0.31fF
C16 Y Gnd 0.31fF
C17 Z Gnd 0.28fF
C18 X Gnd 0.26fF
C19 GND Gnd 0.70fF
C20 Q Gnd 0.15fF
C21 D Gnd 0.20fF
C22 CLK Gnd 0.09fF
C23 VDD Gnd 0.54fF
.ends

