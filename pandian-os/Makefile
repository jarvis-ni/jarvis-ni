CC = gcc
AS = nasm
LD = ld

CFLAGS = -m32 -ffreestanding -nostdlib -nostdinc -fno-builtin -fno-stack-protector -nostartfiles -nodefaultlibs
ASFLAGS = -f elf32
LDFLAGS = -m elf_i386 -T src/linker.ld

KERNEL_OBJ = build/kernel.o
BOOT_OBJ = build/boot.o

.PHONY: all clean iso

all: iso

build/kernel.o: src/kernel.c
	$(CC) $(CFLAGS) -c $< -o $@

build/boot.o: src/boot.asm
	$(AS) $(ASFLAGS) $< -o $@

build/kernel.bin: $(KERNEL_OBJ) $(BOOT_OBJ)
	$(LD) $(LDFLAGS) -o $@ $(BOOT_OBJ) $(KERNEL_OBJ)

iso: build/kernel.bin
	cp build/kernel.bin iso/boot/
	grub2-mkrescue -o pandian-os.iso iso/

clean:
	rm -rf build/* iso/boot/kernel.bin pandian-os.iso