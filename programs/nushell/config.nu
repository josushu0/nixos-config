# config
$env.config.show_banner = false

# variables
$env.STARSHIP_CONFIG = $env.HOME + '/.config/starship/starship.toml'
$env.EDITOR = 'zeditor'

# starship
mkdir ($nu.data-dir | path join "vendor/autoload")
starship init nu | save -f ($nu.data-dir | path join "vendor/autoload/starship.nu")

# zoxide
source ~/.zoxide.nu

# composer
$env.PATH ++= ['~/.config/composer/vendor/bin']
