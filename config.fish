if status is-interactive
    # Отключить приветствие
    set fish_greeting

    # zoxide
    zoxide init fish | source

    # fzf
    fzf --fish | source

    # Алиасы (через функции для совместимости)
    function sudory
        sudo $argv
    end
    function ls
        eza --icons --header --git
    end
    function ll
        eza --icons --long --header --git
    end
    function la
        eza --icons --long --all --header --git
    end
    function g
        git $argv
    end
    function ga
        git add $argv
    end
    function gs
        git status $argv
    end
    function gc
        git commit -m $argv
    end
    function gp
        git push $argv
    end
    function ..
        z .. $argv
    end
    function ...
        z ../.. $argv
    end
    function please
        sudo $argv
    end
    function cd
        z $argv
    end
    function ..
        z .. $argv
    end
    function ...
        z ../.. $argv
    end

    # Начальная директория
    cd $HOME

    # PATH
    set -x PATH $HOME/.local/bin $PATH
    set -Ux PATH "$HOME/.bun/bin" $PATH
end

stty -ixon

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH
