return {
    keywords            = {"fun", "val", "var", "package", "import", "class", "object", "interface", "return", "typealias"},
    types               = {"String", "Int", "Boolean", "Double", "Float", "Long", "Short", "Byte", "Array", "List", "Map", "Any"},
    built_in_functions  = {"println", "print", "listOf", "mapOf", "setOf", "mutableListOf", "arrayOf", "run", "let", "also", "apply"},
    loops_and_ifs       = {"for", "while", "do", "if", "else", "when", "break", "continue"},
    special_keywords    = {"suspend", "coroutine", "by", "lazy", "sealed", "data", "open", "override", "companion", "infix", "inline"},
    comment             = "//",
    multi_line_comment1 = "/*",
    multi_line_comment2 = "*/",
    string_char         = {'"', "'"},
    string_escape_char  = "\\",
    case_sensitivity    = true,
}