ENTRY(_start)
SECTIONS {
  . = 0;
  .header : {
    BYTE(0x62) BYTE(0x46) BYTE(0x4c) BYTE(0x54)                          /* "bFLT" */
    LONG(0x04000000)                                                     /* rev = 4 */
    BYTE(_start >> 24) BYTE(_start >> 16) BYTE(_start >> 8) BYTE(_start) /* entry */
    BYTE(__end >> 24) BYTE(__end >> 16) BYTE(__end >> 8) BYTE(__end)     /* data_start */
    BYTE(__end >> 24) BYTE(__end >> 16) BYTE(__end >> 8) BYTE(__end)     /* data_end */
    BYTE(__end >> 24) BYTE(__end >> 16) BYTE(__end >> 8) BYTE(__end)     /* bss_end */
    LONG(0x00800000)                                                     /* stack = 0x8000 */
    BYTE(__end >> 24) BYTE(__end >> 16) BYTE(__end >> 8) BYTE(__end)     /* reloc_start */
    LONG(0)                                                              /* reloc_count */
    LONG(0x01000000)                                                     /* flags = RAM */
    . = 0x40;
  }
  .text : { *(.text .text.*) }
  .rodata : { *(.rodata .rodata.*) }
  .data : { *(.data .data.*) *(.sdata .sdata.*) }
  __end = .;
}
