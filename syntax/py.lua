return {
    keywords            = {"def", "class", "return", "import", "from", "as", "pass", "lambda", "global", "nonlocal", "del", "with", "yield", "assert", "raise"},
    types               = {"str", "int", "bool", "float", "list", "dict", "set", "tuple", "bytes", "object"},
    built_in_functions  = {"print", "len", "range", "type", "isinstance", "enumerate", "zip", "map", "filter", "sum", "any", "all", "open"},
    loops_and_ifs       = {"for", "while", "if", "elif", "else", "break", "continue", "try", "except", "finally", "match", "case"},
    special_keywords    = {"async", "await", "and", "or", "not", "is", "in", "False", "True", "None"},
    comment             = "#",
    multi_line_comment1 = "\"\"\"",
    multi_line_comment2 = "\"\"\"",
    string_char         = {'"', "'"},
    string_escape_char  = "\\",
    case_sensitivity    = true,
}