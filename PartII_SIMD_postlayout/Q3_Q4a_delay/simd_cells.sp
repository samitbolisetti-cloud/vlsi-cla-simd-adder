* =====================================================================
* simd_cells.sp  -  Part II: SIMD-reconfigurable 8-bit adder (pre-layout)
* 180 nm, VDD = 1.8 V.  Built ONLY from the verified Part I cells in cells.sp
* (INV, AND2, CLA4) - same logic styles and same sizing rules as Part I.
* Requires: .global vdd gnd, TSMC_180nm.txt and cells.sp included before this file.
*
*   CLA0 = low nibble  (A3..A0, B3..B0, CIN0)   -> S3..S0, COUT0
*   CLA1 = high nibble (A7..A4, B7..B4, CIN1)   -> S7..S4, COUT1
*
*   SIMD_MODE = 0 : 8-bit mode      CIN1 = COUT0   (carry crosses the nibble boundary)
*   SIMD_MODE = 1 : dual 4-bit mode CIN1 = 0       (two independent 4-bit additions)
* =====================================================================

* ---------------------------------------------------------------------
* CGATE - carry-gating cell (8T, static CMOS)      CIN1 = COUT0 . (not MODE)
*   INV  : MODE  -> MODEB          (20λ/10λ, off the critical path: MODE is a static setting)
*   AND2 : COUT0 , MODEB -> CIN1   (NAND2 + INV, same sizing as Part I)
*   COUT0 is the late-arriving signal, so it goes to input A of AND2, which drives
*   MN1 - the series nMOS next to the output node (the faster input of the stack).
*   MODEB (static) goes to input B (MN2, the bottom device).
* ---------------------------------------------------------------------
.subckt CGATE COUT0 MODE CIN1
XIM  MODE  MODEB      INV
XAG  COUT0 MODEB CIN1 AND2
.ends CGATE

* ---------------------------------------------------------------------
* ADD8_BASE - baseline direct 8-bit CLA: COUT0 wired straight to CIN1 (no gating)
* ---------------------------------------------------------------------
.subckt ADD8_BASE A0 A1 A2 A3 A4 A5 A6 A7 B0 B1 B2 B3 B4 B5 B6 B7 CIN0
+ S0 S1 S2 S3 S4 S5 S6 S7 COUT0 COUT1
XCLA0 A0 A1 A2 A3 B0 B1 B2 B3 CIN0  S0 S1 S2 S3 COUT0 CLA4
XCLA1 A4 A5 A6 A7 B4 B5 B6 B7 COUT0 S4 S5 S6 S7 COUT1 CLA4
.ends ADD8_BASE

* ---------------------------------------------------------------------
* ADD8_SIMD - SIMD-reconfigurable 8-bit adder: CLA0 -> CGATE -> CLA1
* ---------------------------------------------------------------------
.subckt ADD8_SIMD A0 A1 A2 A3 A4 A5 A6 A7 B0 B1 B2 B3 B4 B5 B6 B7 CIN0 MODE
+ S0 S1 S2 S3 S4 S5 S6 S7 COUT0 COUT1
XCLA0 A0 A1 A2 A3 B0 B1 B2 B3 CIN0 S0 S1 S2 S3 COUT0 CLA4
XCG   COUT0 MODE CIN1 CGATE
XCLA1 A4 A5 A6 A7 B4 B5 B6 B7 CIN1 S4 S5 S6 S7 COUT1 CLA4
.ends ADD8_SIMD
