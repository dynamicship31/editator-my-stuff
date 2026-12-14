return {
    keywords            = {"auto", "const", "enum", "extern", "inline", "register", "restrict", "return", "sizeof", "static", "struct", "typedef", "pragma", "include", "define", "union", "volatile"},
    types               = {"void", "char", "short", "int", "long", "float", "double", "signed", "unsigned", "_Bool", "_Complex", "_Imaginary", "int8_t", "int16_t", "int32_t", "int64_t", "uint8_t", "uint16_t", "uint32_t", "uint64_t", "size_t", "ptrdiff_t"},
    built_in_functions  = {"printf", "scanf", "malloc", "calloc", "realloc", "free", "exit", "memcpy", "memset", "strlen", "strcpy", "strcat", "strcmp", "fopen", "fclose"},
    loops_and_ifs       = {"for", "while", "do", "if", "else", "switch", "case", "default", "break", "continue", "goto"},
    special_keywords    = {"NULL", "true", "false"},
    comment             = "//",
    multi_line_comment1 = "/*",
    multi_line_comment2 = "*/",
    string_char         = {'"', "'"},
    string_escape_char  = "\\",
    case_sensitivity    = true,
}
