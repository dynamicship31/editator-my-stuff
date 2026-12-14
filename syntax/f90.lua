return {
keywords            = {
"program", "module", "subroutine", "function", "contains",
"use", "implicit", "none", "only", "intent", "end",
"in", "out", "inout", "optional", "pointer",
"target", "allocatable", "allocate", "deallocate", "call",
"return", "entry", "block", "data", "parameter",
"save", "public", "private", "interface", "type"
},
types               = {
"integer", "real", "double", "precision", "complex",
"character", "logical"
},
built_in_functions  = {
"print", "write", "read", "open", "close",
"abs", "sqrt", "exp", "log", "sin", "cos", "tan",
"asin", "acos", "atan", "min", "max", "mod",
"shape", "size", "lbound", "ubound", "sum", "product"
},
loops_and_ifs       = {
"do", "while", "if", "then", "else", "where",
"elsewhere", "select", "case", "cycle", "exit", "stop"
},
special_keywords    = {
".true.", ".false.", ".and.", ".or.", ".not.",
".eq.", ".ne.", ".lt.", ".le.", ".gt.", ".ge."
},
comment             = "!",
multi_line_comment1 = "NO MULTILINE 1",
multi_line_comment2 = "NO MULTILINE 2",
string_char         = {'"', "'"},
string_escape_char  = "\\",
case_sensitivity    = false,
}