# Toolchain smoke test

Tool: da65 V2.18 (cc65 package 2.19-1, Termux aarch64) -- same as bm-disasm.

Fixed-bank vectors (end of prg7):
- NMI   $C151
- RESET $FFF3
- IRQ   $FFF3

$FFF3 stub decodes as: SEI ; INC $FFF2 (bit7 write = MMC1 mapper reset) ;
JMP $C000.

Conclusion: dump is genuine, da65+ca65/ld65 chain is usable (full ROM
rebuilds byte-identical via make). Same reset-stub shape as Blaster Master
(which uses INC $FFF4), same MMC1 board family.
