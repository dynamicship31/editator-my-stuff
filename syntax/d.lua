return {
    keywords            = {
        "alias", "align", "asm", "assert", "auto", "body", "cast", "class", 
        "const", "delegate", "delete", "deprecated", "enum", "export", "extern", 
        "final", "finally", "function", "immutable", "import", "inout", "interface", 
        "invariant", "is", "lazy", "macro", "mixin", "module", "new", "nothrow", 
        "out", "override", "package", "pragma", "private", "protected", "public", 
        "pure", "ref", "return", "scope", "shared", "static", "struct", "super", 
        "synchronized", "template", "this", "throw", "typedef", "typeid", "typeof", 
        "union", "unittest", "version", "void", "volatile", "with"
    },
    types               = {
        "bool", "byte", "ubyte", "short", "ushort", "int", "uint", "long", "ulong", 
        "cent", "ucent", "float", "double", "real", "ifloat", "idouble", "ireal", 
        "cfloat", "cdouble", "creal", "char", "wchar", "dchar", "string", "wstring", 
        "dstring", "void"
    },
    built_in_functions  = {
        "writeln", "writefln", "write", "readf", "readln", "format", "to", 
        "enforce", "array", "assocArray", "abs", "min", "max", "cmp"
    },
    loops_and_ifs       = {
        "for", "foreach", "foreach_reverse", "while", "do", "if", "else", 
        "switch", "case", "default", "break", "continue", "goto", "try", "catch"
    },
    special_keywords    = {
        "true", "false", "null", "__FILE__", "__LINE__", "__MODULE__", 
        "__FUNCTION__", "__PRETTY_FUNCTION__", "__DATE__", "__TIME__", 
        "__TIMESTAMP__", "__VENDOR__", "__VERSION__"
    },
    comment             = "//",
    multi_line_comment1 = "/*",
    multi_line_comment2 = "*/",
    string_char         = {'"', "'", "`"},
    string_escape_char  = "\\",
    case_sensitivity    = true,
}