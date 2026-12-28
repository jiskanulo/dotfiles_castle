#
# Executes commands at login pre-zshrc.
#

#
# Browser
#

if [[ "$OSTYPE" == darwin* ]]; then
  export BROWSER='open'
fi

#
# Editors
#

export EDITOR='vi'
export VISUAL='vi'
export PAGER='less'

#
# Language
#

if [[ -z "$LANG" ]]; then
  export LANG='en_US.UTF-8'
fi

#
# Paths
#

# Ensure path arrays do not contain duplicates.
typeset -gU cdpath fpath mailpath path

# Set the the list of directories that cd searches.
# cdpath=(
#   $cdpath
# )

# Set the list of directories that Zsh searches for programs.
path=(
  /{usr/local,opt/homebrew}/{bin,sbin}(N-/)
  /{usr/local,opt/homebrew}/opt/coreutils/libexec/gnubin(N-/)
  /{usr/local,opt/homebrew}/opt/curl/bin(N-/)
  /{usr/local,opt/homebrew}/opt/ffmpeg-full/bin(N-/)
  /{usr/local,opt/homebrew}/opt/ffmpeg/bin(N-/)
  /{usr/local,opt/homebrew}/opt/findutils/libexec/gnubin(N-/)
  /{usr/local,opt/homebrew}/opt/gnu-sed/libexec/gnubin(N-/)
  /{usr/local,opt/homebrew}/opt/imagemagick-full/bin(N-/)
  /{usr/local,opt/homebrew}/opt/mysql-client/bin(N-/)
  $HOME/Library/Application\ Support/JetBrains/Toolbox/scripts(N-/)
  $HOME/bin(N-/)
  $HOME/.antigravity/antigravity/bin(N-/)
  $path
)

fpath=(
  $HOME/.config/zsh/completions(N-/)
  /opt/homebrew/share/zsh/site-functions(N-)
  $fpath
)

# Homebrew
# Let `brew cleanup` drop cached downloads after 30 days (default: 120).
export HOMEBREW_CLEANUP_MAX_AGE_DAYS=30

# composer
if [ $commands[composer] ]; then
  path=(
    $HOME/.composer/vendor/bin(N-/)
    $path
  )
fi

# golang
if [ $commands[go] ]; then
  export GOPATH=$HOME/go
  path=(
    $path
    $GOPATH/bin(N-/)
  )
fi

#
# Less
#

# Set the default Less options.
# Mouse-wheel scrolling has been disabled by -X (disable screen clearing).
# Remove -X and -F (exit if the content fits on one screen) to enable it.
export LESS='-F -g -i -M -R -S -w -X -z-4'

# Set the Less input preprocessor.
# Try both `lesspipe` and `lesspipe.sh` as either might exist on a system.
if (( $#commands[(i)lesspipe(|.sh)] )); then
  export LESSOPEN="| /usr/bin/env $commands[(i)lesspipe(|.sh)] %s 2>&-"
fi

#
# Temporary Files
#

if [[ ! -d "$TMPDIR" ]]; then
  export TMPDIR="/tmp/$LOGNAME"
  mkdir -p -m 700 "$TMPDIR"
fi

TMPPREFIX="${TMPDIR%/}/zsh"
