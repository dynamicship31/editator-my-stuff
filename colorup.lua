resetColor              = "\27[48;2;31;31;31m"
defaultColor            = "\27[38;2;220;200;220m"
keywordsColor           = "\27[1;38;2;255;220;110m"
typesColor              = "\27[38;2;120;120;255m"
builtInFunctionsColor   = "\27[38;5;33m"
loopsAndIfsColor        = "\27[38;2;220;0;120m"
specialKeywordsColor    = "\27[38;5;171m"
stringsColor            = "\27[38;2;100;170;100m"
commentsColor           = "\27[38;5;8m"

local function contains(list, val)
    for i = 1, #list do
        if list[i] == val then return true end
    end
    return false
end

local function utf8_charlen(s, i)
    local byte = s:byte(i)
    if not byte then return 1 end
    if byte < 0x80 then return 1
    elseif byte >= 0xF0 then return 4
    elseif byte >= 0xE0 then return 3
    elseif byte >= 0xC0 then return 2
    else return 1 end
end

function split(content,dividers,comment,multi_line_comment1,multi_line_comment2)
    local token = {}
    local tokens = {}
    local b = 1

    while b <= #content do
        local char_len = utf8_charlen(content, b)
        local character = content:sub(b,b+char_len-1)

        if content:sub(b,b+#multi_line_comment1-1) == multi_line_comment1 then
            if #token ~= 0 then tokens[#tokens + 1] = table.concat(token) end
            token = {}
            tokens[#tokens + 1] = content:sub(b,b+#multi_line_comment1-1)
            b = b+#multi_line_comment1
        elseif content:sub(b,b+#multi_line_comment2-1) == multi_line_comment2 then
            if #token ~= 0 then tokens[#tokens + 1] = table.concat(token) end
            token = {}
            tokens[#tokens + 1] = content:sub(b,b+#multi_line_comment2-1)
            b = b+#multi_line_comment2
        elseif content:sub(b,b+#comment-1) == comment then
            if #token ~= 0 then tokens[#tokens + 1] = table.concat(token) end
            token = {}
            tokens[#tokens + 1] = content:sub(b,b+#comment-1)
            b = b+#comment
        else
            if char_len == 1 and dividers:find(character,1,true) then
                if #token ~= 0 then
                    tokens[#tokens + 1] = table.concat(token)
                    token = {}
                end
                tokens[#tokens + 1] = character
            else token[#token + 1] = character end

            b = b + char_len
        end
    end

    if #token ~= 0 then tokens[#tokens + 1] = table.concat(token) end

    return tokens
end

function explode(str, sep)
    local result = {}
    local pos = 1
    while true do
        local s, e = str:find(sep, pos, true)
        if not s then
            table.insert(result, str:sub(pos))
            break
        end
        table.insert(result, str:sub(pos, s - 1))
        pos = e + 1
    end
    return result
end

function highlight(text,lang_elements)
    local results = {}
    local lines = explode(text,"\n")
    local multi_line_comment = false

    for k = 1, #lines do
        local line = lines[k]
        local result = {}
        local tokens = split(line," */&%!£+-.,;$#^<>()[]{}@:|\\='\"?€~§",lang_elements.comment,lang_elements.multi_line_comment1,lang_elements.multi_line_comment2)
        local comment = false
        local stringcheck = false
        local escape_string = false
        local string_char = ""

        for x = 1, #tokens do
            if multi_line_comment then
                if tokens[x] == lang_elements.multi_line_comment2 then multi_line_comment = false end
                result[#result + 1] = resetColor..commentsColor..tokens[x]..defaultColor
            elseif comment then
                result[#result + 1] = resetColor..commentsColor..tokens[x]..defaultColor
            elseif stringcheck then
                if escape_string then
                    escape_string = false
                elseif tokens[x] == lang_elements.string_escape_char then
                    escape_string = true
                elseif tokens[x] == string_char then
                    stringcheck = false
                end
                result[#result + 1] = resetColor..stringsColor..tokens[x]..defaultColor
            else
                local current_token
                if lang_elements.case_sensitivity == false then
                    current_token = string.lower(tokens[x])
                else
                    current_token = tokens[x]
                end

                if tokens[x] == lang_elements.multi_line_comment1 then
                    result[#result + 1] = resetColor..defaultColor..commentsColor..tokens[x]..defaultColor
                    multi_line_comment = true
                elseif tokens[x] == lang_elements.comment then
                    result[#result + 1] = resetColor..defaultColor..commentsColor..tokens[x]..defaultColor
                    comment = true
                elseif contains(lang_elements.string_char, tokens[x]) then
                    result[#result + 1] = resetColor..defaultColor..stringsColor..tokens[x]..defaultColor
                    stringcheck = true
                    string_char = tokens[x]
                elseif contains(lang_elements.keywords, current_token) then
                    result[#result + 1] = resetColor..defaultColor..keywordsColor..tokens[x].."\27[22m"..defaultColor
                elseif contains(lang_elements.types, current_token) then
                    result[#result + 1] = resetColor..defaultColor..typesColor..tokens[x]..defaultColor
                elseif contains(lang_elements.built_in_functions, current_token) then
                    result[#result + 1] = resetColor..defaultColor..builtInFunctionsColor..tokens[x]..defaultColor
                elseif contains(lang_elements.loops_and_ifs, current_token) then
                    result[#result + 1] = resetColor..defaultColor..loopsAndIfsColor..tokens[x]..defaultColor
                elseif contains(lang_elements.special_keywords, current_token) then
                    result[#result + 1] = resetColor..defaultColor..specialKeywordsColor..tokens[x]..defaultColor
                else
                    result[#result + 1] = resetColor..defaultColor..tokens[x]..defaultColor
                end
            end
        end
        results[#results + 1] = table.concat(result)
    end
    return results
end

function highlight_viewport(text, lang_elements, start_line, end_line)
    local results = {}
    local lines = explode(text, "\n")
    local multi_line_comment = false

    -- Check multiline comment state from line 1 up to start_line - 1
    for k = 1, start_line - 1 do
        if k > #lines then break end
        local line = lines[k]
        local tokens = split(line, " */&%!£+-.,;$#^<>()[]{}@:|\\='\"?€~§", lang_elements.comment, lang_elements.multi_line_comment1, lang_elements.multi_line_comment2)
        for x = 1, #tokens do
            if multi_line_comment then
                if tokens[x] == lang_elements.multi_line_comment2 then
                    multi_line_comment = false
                end
            else
                if tokens[x] == lang_elements.multi_line_comment1 then
                    multi_line_comment = true
                end
            end
        end
    end

    -- Highlight only the visible viewport lines
    for k = start_line, math.min(end_line, #lines) do
        if k < 1 then goto continue end
        local line = lines[k]
        local result = {}
        local tokens = split(line, " */&%!£+-.,;$#^<>()[]{}@:|\\='\"?€~§", lang_elements.comment, lang_elements.multi_line_comment1, lang_elements.multi_line_comment2)
        local comment = false
        local stringcheck = false
        local escape_string = false
        local string_char = ""

        for x = 1, #tokens do
            if multi_line_comment then
                if tokens[x] == lang_elements.multi_line_comment2 then multi_line_comment = false end
                result[#result + 1] = resetColor..commentsColor..tokens[x]..defaultColor
            elseif comment then
                result[#result + 1] = resetColor..commentsColor..tokens[x]..defaultColor
            elseif stringcheck then
                if escape_string then
                    escape_string = false
                elseif tokens[x] == lang_elements.string_escape_char then
                    escape_string = true
                elseif tokens[x] == string_char then
                    stringcheck = false
                end
                result[#result + 1] = resetColor..stringsColor..tokens[x]..defaultColor
            else
                local current_token
                if lang_elements.case_sensitivity == false then
                    current_token = string.lower(tokens[x])
                else
                    current_token = tokens[x]
                end

                if tokens[x] == lang_elements.multi_line_comment1 then
                    result[#result + 1] = resetColor..defaultColor..commentsColor..tokens[x]..defaultColor
                    multi_line_comment = true
                elseif tokens[x] == lang_elements.comment then
                    result[#result + 1] = resetColor..defaultColor..commentsColor..tokens[x]..defaultColor
                    comment = true
                elseif contains(lang_elements.string_char, tokens[x]) then
                    result[#result + 1] = resetColor..defaultColor..stringsColor..tokens[x]..defaultColor
                    stringcheck = true
                    string_char = tokens[x]
                elseif contains(lang_elements.keywords, current_token) then
                    result[#result + 1] = resetColor..defaultColor..keywordsColor..tokens[x].."\27[22m"..defaultColor
                elseif contains(lang_elements.types, current_token) then
                    result[#result + 1] = resetColor..defaultColor..typesColor..tokens[x]..defaultColor
                elseif contains(lang_elements.built_in_functions, current_token) then
                    result[#result + 1] = resetColor..defaultColor..builtInFunctionsColor..tokens[x]..defaultColor
                elseif contains(lang_elements.loops_and_ifs, current_token) then
                    result[#result + 1] = resetColor..defaultColor..loopsAndIfsColor..tokens[x]..defaultColor
                elseif contains(lang_elements.special_keywords, current_token) then
                    result[#result + 1] = resetColor..defaultColor..specialKeywordsColor..tokens[x]..defaultColor
                else
                    result[#result + 1] = resetColor..defaultColor..tokens[x]..defaultColor
                end
            end
        end
        results[#results + 1] = table.concat(result)
        ::continue::
    end

    return results
end
