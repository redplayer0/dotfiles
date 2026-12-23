#
# ~/.bashrc
#

[[ $- != *i* ]] && return

[ -r /usr/share/bash-completion/bash_completion ] && . /usr/share/bash-completion/bash_completion

# Change the window title of X terminals
case ${TERM} in
  xterm*|rxvt*|Eterm*|aterm|kterm|gnome*|interix|konsole*)
    PROMPT_COMMAND='echo -ne "\033]0;${USER}@${HOSTNAME%%.*}:${PWD/#$HOME/\~}\007"'
    ;;
  screen*)
    PROMPT_COMMAND='echo -ne "\033_${USER}@${HOSTNAME%%.*}:${PWD/#$HOME/\~}\033\\"'
    ;;
esac

export WINEPREFIX=$HOME/games/windows/w3champions

export COLORTERM=truecolor
export TERM=tmux-256color
export TERMINAL=alacritty
export EDITOR=nvim
export VISUAL=nvim
export BROWSER=firefox
export PAGER="bat -p"
export MANPAGER="$PAGER"
export BEMENU_SCALE=2
export BEMENU_OPTS="-i --fixed-height --counter always -p 'run:' -l 12 -c -B 1 -W 0.5 --tb #191724 --tf #e0def4 --bdr #9ccfd8 --nb #191724 --nf #6d6a86 --af #6d6a86 --ab #191724 --hb #1f1d2e --hf #e0def4 --fb #191724 --fn 'mononoki Nerd Font 12'"

# export JDTLS_JVM_ARGS="-javaagent:$HOME/code/hackathon/lombok.jar -Xbootclasspath/a:$HOME/code/hackathon/lombok.jar"

export ELECTRON_OZONE_PLATFORM_HINT=auto

# dpi
export QT_AUTO_SCREEN_SCALE_FACTOR=1
# export QT_SCREEN_SCALE_FACTORS=2 
# export GDK_SCALE=2
# export GDK_DPI_SCALE=0.5

# path
export PATH=$PATH:${HOME}/.local/bin
export PATH=$PATH:${HOME}/.bin
# export PATH=$PATH:${HOME}/.dotnet/tools
export PATH=$PATH:${HOME}/node_modules/.bin
# export PATH=$PATH:${HOME}/.nimble/bin
export PATH=$PATH:${HOME}/langs/zig-x86_64-linux-0.17.0-dev.813+2153f8143


# bun
export BUN_INSTALL="$HOME/.bun"
export PATH=$BUN_INSTALL/bin:$PATH

export PS1="[\u@\h \W]$ "

use_color=true

# Set colorful PS1 only on colorful terminals.
# dircolors --print-database uses its own built-in database
# instead of using /etc/DIR_COLORS.  Try to use the external file
# first to take advantage of user additions.  Use internal bash
# globbing instead of external grep binary.
safe_term=${TERM//[^[:alnum:]]/?}   # sanitize TERM
match_lhs=""

unset use_color safe_term match_lhs sh

xhost +local:root > /dev/null 2>&1

# Bash won't get SIGWINCH if another process is in the foreground.
# Enable checkwinsize so that bash will check the terminal size when
# it regains control.  #65623
# http://cnswww.cns.cwru.edu/~chet/bash/FAQ (E11)
shopt -s checkwinsize

shopt -s expand_aliases

# Enable history appending instead of overwriting.  #139609
shopt -s histappend

# ex - archive extractor
ex ()
{
  if [ -f $1 ] ; then
    case $1 in
      *.tar.bz2)   tar xjf $1   ;;
      *.tar.gz)    tar xzf $1   ;;
      *.bz2)       bunzip2 $1   ;;
      *.rar)       unrar x $1     ;;
      *.gz)        gunzip $1    ;;
      *.tar)       tar xf $1    ;;
      *.tbz2)      tar xjf $1   ;;
      *.tgz)       tar xzf $1   ;;
      *.zip)       unzip $1     ;;
      *.Z)         uncompress $1;;
      *.7z)        7z x $1      ;;
      *)           echo "'$1' cannot be extracted via ex()" ;;
    esac
  else
    echo "'$1' is not a valid file"
  fi
}

# edit - edit files in cwd
function edit() {
  file=$(config ls-tree -r main --name-only | sk)
  if [[ -f $file ]]
  then
  $EDITOR $file
  fi
}
# e shortcut for edit
alias e='edit'

# file manager
function y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  yazi "$@" --cwd-file="$tmp"
  if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
    builtin cd -- "$cwd"
  fi
  rm -f -- "$tmp"
}

function pub() {
  local file=$1
  [ -L ${HOME}/.local/bin/${file} ] && rm ${HOME}/.local/bin/${file}
  ln -s "$(realpath ${file})" ${HOME}/.local/bin/${file##*/}
}

# aliases
alias date="date +%Y%m%d%H%M%S"
alias c="clear"
alias ..="cd ./.."
alias path='echo $PATH | tr ":" "\n" | nl'
alias venv="source .venv/bin/activate"
alias nvenv="python -m venv venv"
alias pup="pip install --upgrade pip"
alias sb="source ${HOME}/.bashrc"
alias encrypt="gpg --symmetric --cipher-algo AES256"
alias decrypt="gpg --decrypt"

# programs
alias hype="hyprland"
alias vce="wine ${HOME}/.wine/drive_c/Program\ Files\ \(x86\)/VCE\ Exam\ Simulator\ Demo/player.exe"
alias pluto='julia -e "import Pluto;Pluto.run()"'
alias hx="helix"
alias nv="nvim"
alias o="xdg-open"
alias feh="feh -d"
alias dl="yt-dlp -x --audio-format mp3 -o '${HOME}/mus/%(title)s.%(exts)s'"
alias xprop="xprop | rg WM_CLASS"
alias cal="cal --monday"
alias lsblk="lsblk -f"

# quick edits
alias profile="${EDITOR} ${HOME}/.bash_profile"
alias bashrc="${EDITOR} ${HOME}/.bashrc"
alias term="$EDITOR $HOME/.config/alacritty/alacritty.toml"
# alias xinitrc="$EDITOR $HOME/.xinitrc"
# alias rc="ranger $HOME/.config"
# alias sxrc="$EDITOR $HOME/.config/sxhkd/sxhkdrc"
# alias bsprc="$EDITOR $HOME/.config/bspwm/bspwmrc"

# pacman and yay
# alias pkglist="yay -Qttq > $HOME/.pkglist ; bat -p $HOME/.pkglist"
alias aurupdate='for d in */; do (cd "$d" && git pull && makepkg -sirc --noconfirm); done'
alias sy="sudo pacman -Sy"
alias syu="sudo pacman -Syu"
alias qg="pacman -Q | grep $1"
alias qu="pacman -Qu"
alias qi="pacman -Qeq | sk --preview='pacman -Qi {}' --bind 'enter:execute(sudo pacman --noconfirm -Rs {})'"
alias qe="pacman -Qe | bat -p"
alias S="sudo pacman -S"
alias ss="pacman -Ss"
alias si="pacman -Ss | rg / | awk -F '/' '{print \$2}' | awk '{print \$1}' | sk --preview='pacman -Si {}' --bind 'enter:execute(sudo pacman --noconfirm -S {})'"
alias rs="sudo pacman -Rs"
alias pi="interactive_paru"

# git
alias gls="git ls-files"
alias gi="git init"
alias gb="git branch"
alias gp="git push"
alias gl="git log --graph --oneline"
alias gf="git fetch"
alias gs="git status -s"
alias gc="git commit -m"
alias gca="git commit -a -m"
alias ga="git add"
alias gA="git add -A"
alias gundo="git reset HEAD~"
alias config='/usr/bin/git --git-dir=$HOME/.dotfiles --work-tree=$HOME'
alias config_update='config add -u; config commit -m"$(date) update"; config push'

# rust alternatives
alias cat="bat -p"
alias ls="clear;eza -laa --group-directories-first"
alias f='sk --preview "bat -p {1}" --bind "enter:execute(helix {1})"'

# evals
eval "$(zoxide init bash)"

# sdk man init script
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

# gcm: Haiku writes a commit message for staged changes; approve before committing
gcm() {
  if [ -z "$(git diff --cached)" ]; then
    echo "Nothing staged"; return 1
  fi

  local diff msg ans
  diff=$(git diff --cached --stat; echo; git diff --cached | head -c 30000)

  while :; do
    msg=$(printf '%s' "$diff" | claude -p --model haiku \
      --tools "" \
      --strict-mcp-config \
      --disable-slash-commands \
      --no-session-persistence \
      --system-prompt "You write git commit messages. Output ONLY the message: an imperative subject line under 72 chars, a blank line, then a brief body only if the change needs explaining. No code fences, no preamble." \
      "Write a commit message for this staged diff.") || return

    while :; do
      printf '\n\033[1m--- Proposed commit message ---\033[0m\n%s\n\033[1m-------------------------------\033[0m\n' "$msg"
      read -r -p "[y] commit  [e] edit  [r] regenerate  [n] cancel: " ans
      case "$ans" in
        y|Y) git commit -m "$msg"; return ;;
        e|E) git commit -e -m "$msg"; return ;;
        r|R) break ;;
        n|N|"") echo "Cancelled, nothing committed."; return 1 ;;
        *) echo "Please answer y, e, r or n." ;;
      esac
    done
  done
}
