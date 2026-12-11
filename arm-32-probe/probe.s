@ Smallest static 32-bit Arm Linux executable: it only calls exit(0).
@
@ action.yml runs it on aarch64 hosts to find out whether the CPU and
@ kernel run 32-bit Arm code natively (some Arm64 CPUs, e.g. Neoverse-V3,
@ cannot). If it runs, 32-bit images are run without qemu.
@
@ This file describes every byte of the executable, ELF headers included,
@ so the output does not depend on a linker. Build with GNU binutils for
@ Arm (make), which turns it into the committed file probe (96 bytes).
@ make check verifies that probe matches this source.

        .arm
        .text
        .set    base, 0x10000           @ load address

ehdr:                                   @ ELF header (52 bytes)
        .byte   0x7f, 'E', 'L', 'F'     @ e_ident: magic
        .byte   1                       @ EI_CLASS: ELFCLASS32
        .byte   1                       @ EI_DATA: little endian
        .byte   1                       @ EI_VERSION: EV_CURRENT
        .byte   0                       @ EI_OSABI: System V
        .space  8                       @ EI_ABIVERSION + padding
        .hword  2                       @ e_type: ET_EXEC
        .hword  40                      @ e_machine: EM_ARM
        .word   1                       @ e_version: EV_CURRENT
        .word   base + _start - ehdr    @ e_entry
        .word   phdr - ehdr             @ e_phoff
        .word   0                       @ e_shoff: no section headers
        .word   0x05000000              @ e_flags: EABI version 5
        .hword  phdr - ehdr             @ e_ehsize
        .hword  _start - phdr           @ e_phentsize
        .hword  1                       @ e_phnum
        .hword  0                       @ e_shentsize
        .hword  0                       @ e_shnum
        .hword  0                       @ e_shstrndx

phdr:                                   @ program header (32 bytes)
        .word   1                       @ p_type: PT_LOAD
        .word   0                       @ p_offset: load the whole file
        .word   base                    @ p_vaddr
        .word   base                    @ p_paddr
        .word   end - ehdr              @ p_filesz
        .word   end - ehdr              @ p_memsz
        .word   5                       @ p_flags: PF_R | PF_X
        .word   0x1000                  @ p_align

_start:                                 @ code (12 bytes)
        mov     r0, #0                  @ exit status 0
        mov     r7, #1                  @ syscall number: exit
        svc     #0
end:
