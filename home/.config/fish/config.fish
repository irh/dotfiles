# Remember, config.fish is evaluated _after_ `conf.d/`
# https://fishshell.com/docs/current/language.html#configuration-files
#
# Use this for configuring the Fish shell itself, set general env vars in `conf.d`.

## Enable vim keybindings
set -g fish_key_bindings fish_hybrid_key_bindings

## Set up a local functions dir
set -x LOCAL_FUNCTIONS "$HOME/.config/fish-local/functions"
if path is -d $LOCAL_FUNCTIONS
    set --prepend fish_function_path $LOCAL_FUNCTIONS
end
