# MiTAC_Intel-BHS-coreboot-helper

1.  This is source code setup repository for MiTAC SC513G6/R520G6SB with Intel® Xeon® 6 Processors(LGA4710).
2.  Supported platform:
   - MiTAC SC513G6([https://www.mitaccomputing.com/tw/spec/Motherboards/SC513G6_SC513G6M2NRE](https://www.mitaccomputing.com/tw/spec/Motherboards/SC513G6_SC513G6M2NRE))
   - MiTAC R520G6SB([https://www.mitaccomputing.com/tw/spec/Barebones/R2520G6_R2520G6U2XD](https://www.mitaccomputing.com/tw/spec/Barebones/R2520G6_R2520G6U2XD))

### Clone Repositories

1.  Execute `init.sh` to clone source code, apply patches and configure platform.
   - MiTAC SC513G6: `./init.sh sc513g6`
   - MiTAC R520G6S: `./init.sh r520g6sb`

### Build and Deploy

1.  `cd coreboot`
2.  Copy your own `bzImage` to `site-local/$PLATFORM/`
3.  Execute `make` to build coreboot.
4.  Deploy `build/coreboot.rom` to 64MB SPI flash of platforms.

### Progress

- With these repositories, MiTAC SC513G6/R520G6SB platforms + Intel® Xeon® 6 Processors(LGA4710) can boot to OS(Ubuntu) successfully.
- Support NVME device.
- Debug messages are available through BMC SOL.
