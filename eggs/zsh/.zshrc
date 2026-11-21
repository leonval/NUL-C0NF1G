# bin files
export PATH="$HOME/.dotfiles/bin/:$PATH"

# yolk dotfile manager
export YOLK_DIR="$HOME/.dotfiles"

for file in ~/.dotfiles/eggs/zsh/conf.d/*.zsh(Nn); do
	source "$file"
done

if [[ -f ~/.dotfiles/eggs/zsh/local.d/local.zsh ]]; then
	source ~/.dotfiles/eggs/zsh/local.d/local.zsh
	print -P "%F{green}✓ Local is sourced%f"
else
	print -P "%F{red}x Local is absent%f"
fi

[[ -o interactive ]] && fastfetch
