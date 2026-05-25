# ~/.config/Brewfile
# Run: brew bundle --file=~/.config/Brewfile

# ─── Taps ────────────────────────────────────────────────────
tap "danvergara/tools"
tap "gnebbia/kb", "https://github.com/gnebbia/kb.git"
tap "grishka/grishka"
tap "jesseduffield/lazydocker"
tap "jorgerojas26/lazysql"
tap "morantron/tmux-fingers"
tap "nikitabobko/tap"
tap "openclaw/tap"
tap "steipete/tap"

# ─── CLI Tools ───────────────────────────────────────────────
brew "coreutils"       # GNU core utils (gls, gcat, etc.)
brew "fd"              # Fast file finder
brew "fzf"             # Fuzzy finder
brew "ripgrep"         # Fast grep
brew "wget"
brew "git-flow"
brew "tree-sitter"
brew "pandoc"
brew "telnet"
brew "sk"              # Skim: fzf alternative in Rust
brew "hey"             # HTTP load testing

# ─── Shell Enhancements ──────────────────────────────────────
brew "zsh-autocomplete"
brew "zsh-autosuggestions"
brew "zsh-completions"
brew "zsh-syntax-highlighting"

# ─── Terminal / Multiplexer ───────────────────────────────────
brew "tmux"
brew "morantron/tmux-fingers/tmux-fingers"

# ─── Editor ──────────────────────────────────────────────────
brew "neovim"
brew "luarocks"

# ─── Task Management ─────────────────────────────────────────
brew "task"            # Taskwarrior
brew "taskwarrior-tui"
brew "timewarrior"

# ─── Development: Node ───────────────────────────────────────
brew "node"
brew "nvm"

# ─── Development: Go ─────────────────────────────────────────
brew "go"

# ─── Development: PHP ────────────────────────────────────────
brew "php", restart_service: :changed
brew "php@8.2", restart_service: :changed
brew "cocoapods"

# ─── Development: Database ───────────────────────────────────
brew "postgresql@18"
brew "mysql-client", link: true

# ─── Docker / Containers ─────────────────────────────────────
brew "colima", restart_service: :changed
brew "docker"
brew "docker-buildx"
brew "docker-compose"

# ─── Media / Graphics ────────────────────────────────────────
brew "ffmpeg"
brew "imagemagick"
brew "icu4c@77"
brew "webp"

# ─── TUIs / Visual Tools ─────────────────────────────────────
brew "lazygit"
brew "jesseduffield/lazydocker/lazydocker"
brew "nicotine-plus"

# ─── Android ─────────────────────────────────────────────────
brew "scrcpy"          # Android screen mirror

# ─── Casks: Apps ─────────────────────────────────────────────
cask "nikitabobko/tap/aerospace"      # Tiling window manager
cask "ghostty"                        # Terminal
cask "copilot-cli"
cask "drawio"
cask "firefox@developer-edition"
cask "flutter"
cask "google-chrome"
cask "grishka/grishka/neardrop"       # AirDrop for Android
cask "puremac"
cask "tunnelblick"                    # VPN
cask "vlc"
cask "xld"                            # Audio converter
cask "android-platform-tools"

# ─── Casks: Fonts ────────────────────────────────────────────
cask "font-fira-code-nerd-font"
cask "font-victor-mono-nerd-font"

# ─── Global npm packages ─────────────────────────────────────
npm "corepack"
npm "markdownlint-cli2"
npm "markdownlint"
npm "tree-sitter-cli"

# ─── Global Go tools ─────────────────────────────────────────
go "github.com/air-verse/air"
go "golang.org/x/tools/gopls"
go "github.com/a-h/templ/cmd/templ"
