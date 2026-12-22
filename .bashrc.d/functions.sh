# Config Betterrr
config() {
  if   [ $1 = "bash"  ];  then nvim "$HOME/.bashrc";
  elif [ $1 = "bat"   ];  then nvim "$HOME/.config/bat/config";
  elif [ $1 = "kitty" ];  then nvim "$HOME/.config/kitty/kitty.conf";
  elif [ $1 = "tmux"  ];  then nvim "$HOME/.tmux.conf";
  elif [ $1 = "nvim"  ];  then nvim "$HOME/.config/nvim/init.lua";
  elif [ $1 = "vim"   ];  then nvim "$HOME/.config/nvim/init.lua";
  else echo "No config for $1 😿"; fi;
}

# `wiki` takes you to the first wiki
# `wiki 2` takes you to the second, etc.
wiki() {
  nvim -c :VimwikiIndex"$1" 
}

lazy() {
  git pull origin main;
  git add -A;
  git commit --allow-empty-message -m "";
  git push origin main
}

morning() {
  TZ=America/New_York
  local file="$HOME/apps/wiki/morning-pages/$(date +%Y-%m-%d).wiki"
  if [[ ! -f "$file" ]]
  then printf '%s\n\n\n' "$(date +'%Y-%m-%d')" > "$file"; fi

  # run NeoVim on insert mode at the end of the file
  nvim '+' -c 'startinsert' -c 'TimerStart 10m Morning' "$file"
}

# Checks if we really want to shut down if we're inside an SSH session
# (to avoid accidentally turning off the wrong computer!)
shutdown() {
  if [[ -n "$SSH_CONNECTION" || -n "$SSH_TTY" ]]; then
    echo "⚠ You are in an SSH session with $(hostname)"
    read -rp "Shut down the remote machine? Type 'yes' to confirm: " confirm
    if [[ "$confirm" != "yes" ]]; then
      echo "Shutdown aborted."
      return 1
    fi
  fi
  command sudo /sbin/shutdown "$@"
}

# handles both macOS and Linux
open() {
  if command -v xdg-open >/dev/null 2>&1; 
  then xdg-open "$@"
  else command open "$@"
  fi
}

# make `cd ...` go up two directories, `cd ....` up three, etc.
# all other behavior is preserved! e.g. `cd -P ..../path` still works 
cd() {
    # Match a run of three or more dots, optionally followed by "/more/path".
    #   ^            start
    #   (\.\.\.+)    group 1: three or more literal dots
    #   (/.*)?       group 2: an optional slash and the rest of a path
    #   $            end
    local pattern='^(\.\.\.+)(/.*)?$'

    # Only the last argument can be the directory
    # anything before it is an option such as -P or -L, or `--` 
    # ${!#} is the last argument (indirect expansion of $#, the argument count)
    #
    # If there are no arguments, or the last one is not a run of dots, there
    # is nothing to rewrite: hand everything to the real cd and return its
    # exit status, so `cd blah && make` still behaves.
    if (( $# == 0 )) || ! [[ ${!#} =~ $pattern ]]; then
        builtin cd "$@"
        return
    fi

    local dots="${BASH_REMATCH[1]}"    # e.g. "...."
    local rest="${BASH_REMATCH[2]}"    # e.g. "/src", or empty

    # Levels to climb = number of dots minus one:
    # ".." is one level, "..." is two, "...." is three, ...
    local levels=$(( ${#dots} - 1 ))

    # Build "../../.." with one ".." per level. Start with the first level
    # and append "/.." for each remaining one.
    local path=".."
    local i
    for (( i = 1; i < levels; i++ )); do
        path+="/.."
    done

    # Reattach whatever followed the dots, if anything.
    path+="$rest"

    # Replace the last argument with the expanded path, keeping any options
    # that came before it. "${@:1:$#-1}" is every argument except the last.
    set -- "${@:1:$#-1}" "$path"

    # `builtin` is essential!
    # a bare `cd` would call this function again, recursively, forever.
    builtin cd "$@"
}

yank() {
    if [ $# -eq 0 ]; then
        echo "usage: yank <file>..." >&2
        return 1
    fi
    cat -- "$@" | kitten clipboard
}


_confirm() {
    local reply
    read -r -p "$1 [y/N] " reply
    [[ $reply == [Yy]* ]]
}

# Zip up a file or directory
tzip() {
    if [ $# -ne 1 ] || [ ! -e "$1" ]; then
        echo "usage: targz <directory or file>" >&2
        return 1
    fi
    local src="${1%/}"
    local out="$src.tar.gz"

    # don't overwrite without permission!
    if [ -e "$out" ]; then
        _confirm "$out already exists. Overwrite?" || return 1
    fi
    tar -czf "$out" -C "$(dirname "$src")" "$(basename "$src")"
}

# Unzip said file or directory
tunzip() {
    if [ $# -ne 1 ] || [ ! -f "$1" ]; then
        echo "usage: untargz <file.tar.gz>" >&2
        return 1
    fi

    # don't overwrite without permission!
    local conflicts
    conflicts=$(tar -tzf "$1" | while IFS= read -r path; do
        if [[ $path != */ && -e $path ]]; then printf '%s\n' "$path"; fi
    done)
    if [ -n "$conflicts" ]; then
        printf 'These files already exist:\n%s\n' "$conflicts"
        _confirm "Overwrite them?" || return 1
        tar -xzf "$1"
    else
        tar -xzkf "$1"
    fi
}
