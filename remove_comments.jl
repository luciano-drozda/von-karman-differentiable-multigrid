function remove_comments_in_folder(folder::AbstractString; extensions=(".jl",))
    for (root, _, files) in walkdir(folder)
        for file in files
            if any(endswith(file, ext) for ext in extensions)
                path = joinpath(root, file)
                lines = readlines(path)
                cleaned = String[]
                for line in lines
                    stripped, had_comment = strip_comment(line)
                    was_blank_before = isempty(strip(line))
                    if had_comment && isempty(strip(stripped)) && !was_blank_before
                        continue
                    end
                    push!(cleaned, stripped)
                end
                open(path, "w") do io
                    for line in cleaned
                        println(io, line)
                    end
                end
            end
        end
    end
end

function strip_comment(line::AbstractString)
    in_string = false
    quote_char = '\0'
    i = firstindex(line)
    while i <= lastindex(line)
        c = line[i]
        if in_string
            if c == '\\'
                i = nextind(line, i)
            elseif c == quote_char
                in_string = false
            end
        else
            if c == '"' || c == '\''
                in_string = true
                quote_char = c
            elseif c == '#'
                return rstrip(line[1:prevind(line, i)]), true
            end
        end
        i = nextind(line, i)
    end
    return line, false
end

remove_comments_in_folder(@__DIR__)
