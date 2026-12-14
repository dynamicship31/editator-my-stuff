return {
    keywords            = {"proc", "func", "method", "iterator", "template", "macro", "converter", "type", "object", "enum", "distinct", "tuple", "concept", "return", "import", "from", "include", "export", "as", "discard", "defer", "var", "let", "const", "static", "bind", "mixin", "using"},
    types               = {"int", "int8", "int16", "int32", "int64", "uint", "uint8", "uint16", "uint32", "uint64", "float", "float32", "float64", "bool", "char", "string", "cstring", "seq", "array", "set", "openArray", "varargs", "range", "ref", "ptr", "pointer", "typedesc", "void", "auto", "any"},
    built_in_functions  = {"echo", "print", "len", "high", "low", "inc", "dec", "add", "delete", "insert", "pop", "newSeq", "new", "repr", "ord", "chr", "abs", "min", "max", "clamp", "defined", "declared", "typeof", "sizeof", "compileOption"},
    loops_and_ifs       = {"for", "while", "if", "elif", "else", "case", "of", "break", "continue", "try", "except", "finally", "raise"},
    special_keywords    = {"and", "or", "xor", "not", "div", "mod", "shl", "shr", "in", "notin", "is", "isnot", "true", "false", "nil", "result"},
    comment             = "#",
    multi_line_comment1 = "#[",
    multi_line_comment2 = "]#",
    string_char         = {'"'},
    string_escape_char  = "\\",
    case_sensitivity    = false,
}
