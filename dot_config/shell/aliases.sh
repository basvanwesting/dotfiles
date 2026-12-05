# Shell-agnostic aliases. Sourced by ~/.zshrc (macOS) and ~/.bashrc (Omarchy).

# Git
alias g='git status'
alias gd='git diff'
alias gapa='git add --patch'
alias gaa='git add --all'
alias gc='git commit --verbose'
alias 'gc!'='git commit --verbose --amend'
alias gl='git pull'
alias gp='git push'
alias gdc='git diff --cached'
alias gr="git log --graph --pretty=format:'%C(yellow)%h %ad %an%Cgreen%d %Creset%s' --date=short"
alias gt="git log --graph --simplify-by-decoration --pretty=format:'%d' --date=short --all"
alias gg='lazygit'

# Dotfiles (README "Workflow")
alias dp='dotpush'
alias dl='dotpull'

# Processes
alias psp='ps aux | grep -Ev "Evernote|Dropbox" | grep -Ei --color "ruby|rails|rake|spring|puma|unicorn|delayed|vbox|python|neovim|phantomjs|beam|erlang|elixir|vim|coc"'

# Rails: bundle exec rspec
alias btmo='git ls-files --modified --others spec | grep _spec.rb | tee /dev/tty | xargs bundle exec rspec'
alias btt="git status spec | grep -v 'deleted: ' | grep -o -E '\S+(_spec.rb|\/)$' | tee /dev/tty | xargs bundle exec rspec"
alias bth='git show --name-only --no-notes --oneline HEAD | grep _spec.rb | tee /dev/tty | xargs bundle exec rspec'
alias btf="fzf -m --bind enter:clear-selection+select-all+accept --query '_spec.rb$ ' | tee /dev/tty | xargs bundle exec rspec"
alias btof='bundle exec rspec --only-failures'

# Rails: bundle exec spring rspec
alias ss='bundle exec spring stop'
alias stmo='git ls-files --modified --others spec | grep _spec.rb | tee /dev/tty | xargs bundle exec spring rspec'
alias stt="git status spec | grep -v 'deleted: ' | grep -o -E '\S+(_spec.rb|\/)$' | tee /dev/tty | xargs bundle exec spring rspec"
alias sth='git show --name-only --no-notes --oneline HEAD | grep _spec.rb | tee /dev/tty | xargs bundle exec spring rspec'
alias stf="fzf -m --bind enter:clear-selection+select-all+accept --query '_spec.rb$ ' | tee /dev/tty | xargs bundle exec spring rspec"
alias stof='bundle exec spring rspec --only-failures'

alias wiki='e ~/bin/wiki'

# Machine-local, unmanaged (client project shortcuts etc.): not in the public repo.
[ -r "$HOME/.config/shell/local.sh" ] && . "$HOME/.config/shell/local.sh"

# Shell
# Restart the current shell in place: bash sets $BASH, zsh does not.
alias reload='exec "${BASH:-zsh}"'
