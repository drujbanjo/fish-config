function fish_prompt
    # Цвет для пути
    set_color $fish_color_cwd
    echo -n (prompt_pwd --full-length-dirs=999)

    # Git-ветка, если есть
    if git rev-parse --is-inside-work-tree >/dev/null 2>&1
        set branch (git symbolic-ref --short HEAD 2>/dev/null)
        if test -n "$branch"
            set_color green
            echo -n " ( $branch)"
        end
    end

    # Перевод строки
    echo

    # Стрелка на новой строке
    set_color 7aa2f7
    echo -n '❯ '

    set_color normal
end
