set -l plugin (path resolve (status dirname)/../conf.d/magic-enter.fish)
mkdir -p $XDG_CONFIG_HOME/fish/conf.d $XDG_CONFIG_HOME/fish/functions
ln -s $plugin $XDG_CONFIG_HOME/fish/conf.d/

# A fresh fish, so conf.d runs at startup the way it does for a user.
function magic_cmd
    fish -c magic-enter-cmd
end

# Outside any git repo, so the default is plain ls.
cd $TMPDIR

@test "the default command is ls outside a git repo" (magic_cmd) = ls

printf '%s\n' 'function magic-enter-cmd' '    echo custom' 'end' \
    >$XDG_CONFIG_HOME/fish/functions/magic-enter-cmd.fish

@test "a user's magic-enter-cmd replaces the default" (magic_cmd) = custom
