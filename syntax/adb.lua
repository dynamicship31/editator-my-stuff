return {
    keywords            = {
        "abort", "abs", "abstract", "accept", "access", "aliased", "all",
        "and", "array", "at", "begin", "body", "constant", "declare",
        "delay", "delta", "digits", "do", "entry", "exception", "function",
        "generic", "in", "interface", "is", "limited", "mod", "new", "not",
        "null", "of", "or", "others", "out", "overriding", "package",
        "parallel", "pragma", "private", "procedure", "protected", "raise",
        "range", "record", "rem", "renames", "requeue", "return", "reverse",
        "separate", "some", "subtype", "synchronized", "tagged", "task",
        "terminate", "type", "use", "with", "xor"
    },
    types               = {
        "boolean", "integer", "natural", "positive", "float", "long_float",
        "short_integer", "long_integer", "character", "wide_character",
        "wide_wide_character", "string", "wide_string", "wide_wide_string",
        "duration", "address", "storage_offset", "storage_count"
    },
    built_in_functions  = {
        "put", "put_line", "get", "get_line", "new_line", "skip_line",
        "image", "value", "first", "last", "length", "range", "pos", "val",
        "succ", "pred", "min", "max", "unchecked_conversion",
        "unchecked_deallocation"
    },
    loops_and_ifs       = {
        "if", "then", "elsif", "else", "end", "case", "when", "loop",
        "while", "for", "exit", "goto", "select", "then abort"
    },
    special_keywords    = {
        "true", "false", "null", "standard", "ada", "text_io",
        "system", "interfaces", "unchecked_access", "access", "class"
    },
    comment             = "--",
    multi_line_comment1 = "[NO MULTILINE COMMENT]",
    multi_line_comment2 = "[NO MULTILINE COMMENT]",
    string_char         = {'"', "'"},
    string_escape_char  = "",
    case_sensitivity    = false,
}