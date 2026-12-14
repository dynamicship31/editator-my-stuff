return {
    keywords            = {
        "def", "end", "class", "module", "return", "yield", "super",
        "alias", "undef", "defined?", "BEGIN", "END", "require", "require_relative", "include", "extend"
    },
    types               = {
        "String", "Integer", "Float", "Numeric", "Array", "Hash", "Symbol",
        "TrueClass", "FalseClass", "NilClass", "Regexp", "Range", "Proc", "Lambda", "Object", "Class", "Module"
    },
    built_in_functions  = {
        "puts", "print", "p", "pp", "gets", "chomp", "raise", "fail", "catch", "throw",
        "lambda", "proc", "open", "each", "map", "select", "reject", "reduce", "inject",
        "attr_reader", "attr_writer", "attr_accessor", "private", "protected", "public"
    },
    loops_and_ifs       = {
        "if", "elsif", "else", "unless", "case", "when", "then",
        "while", "until", "for", "in", "do", "break", "next", "redo", "retry",
        "begin", "rescue", "ensure"
    },
    special_keywords    = {
        "self", "nil", "true", "false", "and", "or", "not",
        "__FILE__", "__LINE__", "__ENCODING__"
    },
    comment             = "#",
    multi_line_comment1 = "=begin",
    multi_line_comment2 = "=end",
    string_char         = {'"', "'", "`"},
    string_escape_char  = "\\",
    case_sensitivity    = true,
}