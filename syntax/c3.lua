return {
    keywords            = {"alias", "attrdef", "bitstruct", "const", "constdef", "define", "distinct", "enum", "extern", "fault", "faultdef", "fn", "import", "interface", "macro", "module", "return", "static", "struct", "tlocal", "typedef", "union"},
    types               = {"void", "bool", "ichar", "char", "short", "ushort", "int", "uint", "long", "ulong", "int128", "uint128", "iptr", "uptr", "isz", "usz", "float16", "bfloat", "float", "double", "any", "typeid", "fault"},
    built_in_functions  = {"printf", "printfn", "print", "printn", "treadline", "malloc", "calloc", "realloc", "free"},
    loops_and_ifs       = {"for", "foreach", "foreach_r", "while", "do", "if", "else", "switch", "case", "default", "break", "continue", "nextcase"},
    special_keywords    = {"null", "true", "false"},
    comment             = "//",
    multi_line_comment1 = "/*",
    multi_line_comment2 = "*/",
    string_char         = {'"', "'"},
    string_escape_char  = "\\",
    case_sensitivity    = true,
}