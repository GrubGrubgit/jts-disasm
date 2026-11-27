# Journey to Silius (USA) -- disassembly repo

Device-local 6502 disassembly of Journey to Silius (USA) (NES, mapper 1/MMC1).
Target: a ca65/ld65-reassemblable disassembly that rebuilds byte-identical ROM.

ROM (never committed; lives at ../work/roms-new/journey-to-silius-usa.nes):
- size 262160B, crc32 8f77cce0
- PRG 8x16KB = 131072B, CHR 16x8KB = 131072B
- mapper 1 (MMC1). Last 16KB PRG bank fixed at $C000.

Pipeline (tools/rebuild.sh, reproducible from the ROM alone): same mechanism
as bm-disasm -- split_rom.py -> harvest.py -> analyze.py -> da65 -> ca65 ->
ld65 -> per-bank cmp -> full ROM cmp. No game-specific entry seeds yet;
bank 7 starts from harvest entries + fixed-bank refs + iNES vectors.

Status: PENDING first rebuild run.
