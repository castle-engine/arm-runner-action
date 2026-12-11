# Builds probe from probe.s with GNU binutils for Arm, e.g. Debian/Ubuntu
# package binutils-arm-linux-gnueabi. See probe.s.

CROSS ?= arm-linux-gnueabi-
AS = $(CROSS)as
OBJCOPY = $(CROSS)objcopy

probe: probe.s
	$(AS) -o probe.o probe.s
	$(OBJCOPY) -O binary -j .text probe.o $@
	rm -f probe.o
	chmod +x $@

# Rebuilds probe from probe.s and fails if it differs from the committed file.
check:
	$(AS) -o check.o probe.s
	$(OBJCOPY) -O binary -j .text check.o check.bin
	rm -f check.o
	cmp probe check.bin
	rm -f check.bin
	@echo "probe matches probe.s"

.PHONY: check
