return {
    keywords            = {"and", "break", "do", "else", "elseif", "end", "false", "for", "function", "goto", "if", "in", "local", "nil", "not", "or", "repeat", "return", "then", "true", "until", "while"},
    types               = {"nil", "boolean", "number", "string", "userdata", "function", "thread", "table"},
    built_in_functions  = {
        "assert", "collectgarbage", "dofile", "error", "getmetatable",
        "ipairs", "load", "loadfile", "next", "pairs", "pcall", "print",
        "rawequal", "rawget", "rawlen", "rawset", "select", "setmetatable",
        "tonumber", "tostring", "type", "xpcall", "coroutine", "debug",
        "io", "math", "os", "package", "string", "table", "utf8", "on", "set_color", "set_attribute", "get_attribute",
        "wait", "set_line", "get_current_line", "get_cursor_pos", "append_line_at"},
    loops_and_ifs       = {"for", "while", "repeat", "until", "if", "elseif", "else", "end", "break", "goto"},
    special_keywords    = {"nil", "true", "false", "_G", "_VERSION"},
    comment             = "--",
    multi_line_comment1 = "--[[",
    multi_line_comment2 = "]]",
    string_char         = {'"', "'"},
    string_escape_char  = "\\",
    case_sensitivity    = true,
}
