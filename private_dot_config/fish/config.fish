alias r="ranger-cd"
alias ls="eza"

set -gx EDITOR nvim
set -gx VISUAL nvim

function fish_greeting
end

fish_vi_key_bindings

fish_add_path /usr/local/go/bin 
fish_add_path ~/bin
fish_add_path ~/go/bin
fish_add_path ~/.cargo/bin
fish_add_path ~/.local/bin

if test -e /opt/homebrew/bin/brew; and status --is-interactive
  eval (/opt/homebrew/bin/brew shellenv)
end

pyenv init - | source
 
# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
if test -f /opt/miniconda3/bin/conda
    eval /opt/miniconda3/bin/conda "shell.fish" "hook" $argv | source
else
    if test -f "/opt/miniconda3/etc/fish/conf.d/conda.fish"
        . "/opt/miniconda3/etc/fish/conf.d/conda.fish"
    else
        set -x PATH "/opt/miniconda3/bin" $PATH
    end
end
# <<< conda initialize <<<

function y
	set tmp (mktemp -t "yazi-cwd.XXXXXX")
	yazi $argv --cwd-file="$tmp"
	if read -z cwd < "$tmp"; and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
		builtin cd -- "$cwd"
	end
	rm -f -- "$tmp"
end
