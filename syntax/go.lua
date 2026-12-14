return {
    keywords            = {
        "break", "default", "func", "interface", "select",
        "case", "defer", "go", "map", "struct",
        "chan", "else", "goto", "package", "switch",
        "const", "fallthrough", "if", "range", "type",
        "continue", "for", "import", "return", "var"
    },
    types               = {
        "bool", "string",
        "int", "int8", "int16", "int32", "int64",
        "uint", "uint8", "uint16", "uint32", "uint64", "uintptr",
        "float32", "float64",
        "complex64", "complex128",
        "byte", "rune", "any", "comparable", "error"
    },
    built_in_functions  = {
        "append", "cap", "clear", "close", "complex", "copy",
        "delete", "imag", "len", "make", "max", "min",
        "new", "panic", "print", "println", "real", "recover"
    },
    loops_and_ifs       = {
        "for", "if", "else", "switch", "case", "select", "default", "break", "continue", "goto"
    },
    special_keywords    = {
        "go", "defer", "chan", "fallthrough", "iota", "nil", "true", "false"
    },
    comment             = "//",
    multi_line_comment1 = "/*",
    multi_line_comment2 = "*/",
    string_char         = {'"', "'", "`"},
    string_escape_char  = "\\",
    case_sensitivity    = true,
}