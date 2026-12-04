# Silence banner
$env.config.show_banner = false

# Shell integrations
source ~/.config/nushell/starship.nu
source ~/.config/nushell/zoxide.nu
source ~/.config/nushell/atuin.nu

# Aliases
alias cd = z
alias cat = bat --plain --paging=never
alias ff = fastfetch
alias neofetch = fastfetch
alias helix = hx
alias lg = lazygit

# Direnv integration
use std/config *

$env.config.hooks.env_change.PWD = (
    $env.config.hooks.env_change.PWD? | default []
)

$env.config.hooks.env_change.PWD ++= [{||
    if (which direnv | is-empty) {
        return
    }

    direnv export json
    | from json
    | default {}
    | load-env

    $env.PATH = do (env-conversions).path.from_string $env.PATH
}]

# Alt+S toggle sudo
$env.config.keybindings ++= [
    {
        name: toggle_sudo
        modifier: alt
        keycode: char_s
        mode: [emacs vi_insert vi_normal]
        event: {
            send: executehostcommand
            cmd: "let cmd = (commandline); commandline edit (if $cmd starts-with 'sudo ' { $cmd | str replace -r '^sudo ' '' } else { 'sudo ' ++ $cmd });"
        }
    }
]
