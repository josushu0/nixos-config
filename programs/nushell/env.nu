# pnpm
$env.PNPM_HOME = "/home/josue/.local/share/pnpm"
$env.PATH = ($env.PATH | split row (char esep) | prepend $env.PNPM_HOME )
# pnpm end

zoxide init nushell | save -f ~/.zoxide.nu
