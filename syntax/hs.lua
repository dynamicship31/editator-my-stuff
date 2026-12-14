return {
    keywords            = {"class", "data", "default", "deriving", "do", "else", "if", "import", "in", "infix", "infixl", "infixr", "instance", "let", "module", "newtype", "of", "then", "type", "where"},
    types               = {"Int", "Integer", "Float", "Double", "Char", "String", "Bool", "IO", "Maybe", "Either", "Ordering", "Show", "Read", "Eq", "Ord", "Num", "Integral", "Fractional", "Floating", "Monad", "Functor", "Applicative"},
    built_in_functions  = {"map", "filter", "foldr", "foldl", "head", "tail", "init", "last", "length", "null", "reverse", "elem", "lookup", "zip", "zipWith", "take", "drop", "lines", "words", "putStr", "putStrLn", "print", "getLine", "return"},
    loops_and_ifs       = {"if", "then", "else", "case", "of"},
    special_keywords    = {"True", "False", "Nothing", "Just", "Left", "Right", "undefined", "otherwise"},
    comment             = "--",
    multi_line_comment1 = "{-",
    multi_line_comment2 = "-}",
    string_char         = {'"', "'"},
    string_escape_char  = "\\",
    case_sensitivity    = true,
}