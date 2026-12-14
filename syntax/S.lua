return {
    keywords            = {
        "file", "text", "data", "bss", "rodata", "section",
        "global", "globl", "extern", "type", "size", "align",
        "p2align", "balign", "comm", "lcomm", "equ", "set",
        "byte", "short", "word", "long", "quad", "ascii",
        "asciz", "string", "fill", "space", "zero", "org",
        "cfi_startproc", "cfi_endproc", "cfi_def_cfa", "cfi_offset"
    },
    types               = {
        "%rax", "%rbx", "%rcx", "%rdx", "%rsi", "%rdi", "%rbp", "%rsp",
        "%r8", "%r9", "%r10", "%r11", "%r12", "%r13", "%r14", "%r15",
        "%eax", "%ebx", "%ecx", "%edx", "%esi", "%edi", "%ebp", "%esp",
        "%r8d", "%r9d", "%r10d", "%r11d", "%r12d", "%r13d", "%r14d", "%r15d",
        "%ax", "%bx", "%cx", "%dx", "%si", "%di", "%bp", "%sp",
        "%al", "%bl", "%cl", "%dl", "%sil", "%dil", "%bpl", "%spl",
        "%ah", "%bh", "%ch", "%dh",
        "%xmm0", "%xmm1", "%xmm2", "%xmm3", "%ymm0", "%ymm1", "%zmm0"
    },
    built_in_functions  = {
        "mov", "movl", "movq", "movb", "movw", "movzbq", "movzlq",
        "push", "pushq", "pop", "popq", "lea", "leaq",
        "add", "addq", "sub", "subq", "imul", "imulq", "idiv", "idivq",
        "inc", "dec", "and", "or", "xor", "not", "sal", "sar", "shl", "shr",
        "cmp", "cmpq", "test", "testq", "call", "ret", "nop"
    },
    loops_and_ifs       = {
        "jmp", "je", "jne", "jz", "jnz", "jg", "jge", "jl", "jle",
        "ja", "jae", "jb", "jbe", "js", "jns", "jo", "jno", "loop"
    },
    special_keywords    = {
        "@function", "@object", "@progbits", "@nobits"
    },
    comment             = "#",
    multi_line_comment1 = "/*",
    multi_line_comment2 = "*/",
    string_char         = {'"', "'"},
    string_escape_char  = "\\",
    case_sensitivity    = false,
}