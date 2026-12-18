.PHONY: help
help: ## Show this help message
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-35s\033[0m %s\n", $$1, $$2}'


#     .--.
#    |o_o |
#    |:_/ |
#   //   \ \
#  (|     | )
# /'\_   _/`\
# \___)=(___/    Przemek Borys
#
# General Linux Dotfiles

.PHONY link_claude_code_configuration:
link_claude_code_configuration: ## Link Claude Code configuration file
	@$(CURDIR)/link_config.sh "Claude Code Configuration" "$(CURDIR)/dot_config/claude/settings.json" "~/.config/claude/settings.json" --mkdir


.PHONY link_starship_configuration:
link_starship_configuration: ## Link Starship configuration file
	@$(CURDIR)/link_config.sh "Starship Configuration" "$(CURDIR)/config_files/starship.toml" "~/.config/starship.toml"


.PHONY bash_configuration:
bash_configuration: ## Link Bash configuration file
	@$(CURDIR)/link_config.sh "Bash Configuration" "$(CURDIR)/bash/.bashrc" "~/.bashrc"


.PHONY link_ghostty_configuration:
link_ghostty_configuration: ## Link Ghostty terminal configuration file
	@$(CURDIR)/link_config.sh "Ghostty Configuration" "$(CURDIR)/dot_config/ghostty/config" "~/.config/ghostty/config" --mkdir


.PHONY link_fish_configuration:
link_fish_configuration: ## Link Fish shell configuration file
	@mkdir -p ~/.config/fish/functions
	@$(CURDIR)/link_config.sh "Fish Configuration" "$(CURDIR)/fish/config.fish" "~/.config/fish/config.fish"
	@$(CURDIR)/link_config.sh "Fish Rootless Docker Configuration" "$(CURDIR)/fish/conf.d/docker_rootless.fish" "~/.config/fish/conf.d/docker_rootless.fish" --mkdir
	@ln -s $(CURDIR)/fish/functions/* ~/.config/fish/functions/


.PHONY link_tmux_configuration:
link_tmux_configuration: ## Link tmux configuration file
	@$(CURDIR)/link_config.sh "Tmux Configuration" "$(CURDIR)/config_files/.tmux.conf" "~/.config/tmux/tmux.conf"


.PHONY link_code_configuration:
link_code_configuration: ## Link VSCode configuration file
	ln -s $(CURDIR)/code/settings.json ~/.config/Code/User


.PHONY link_micro_configuration:
link_micro_configuration: ## Link Micro editor configuration files
	rm -rf ~/.config/micro
	mkdir -p ~/.config/micro
	ln -s $(CURDIR)/micro/* ~/.config/micro


.PHONY git_config:
git_config: ## Configure git settings (all settings except user info)
	# Setup from following article:
	# https://blog.gitbutler.com/how-git-core-devs-configure-git/

	@echo "Configuring git global settings..."

	# Push settings
	git config --global push.default simple
	git config --global push.autoSetupRemote true

	# Aliases
	git config --global alias.plr "pull --rebase"
	git config --global alias.commitlog "log --pretty=format:'%ad - %an: %s' --date=iso"

	# Color
	git config --global color.ui true

	# Merge settings
	git config --global merge.ff no
	git config --global merge.commit no
	git config --global merge.conflictstyle diff3

	# Init
	git config --global init.defaultBranch master

	# Pull
	git config --global pull.rebase true

	# Column
	git config --global column.ui auto

	# Branch & Tag sorting
	git config --global branch.sort -committerdate
	git config --global tag.sort version:refname

	# Fetch settings
	git config --global fetch.prune true
	git config --global fetch.pruneTags true
	git config --global fetch.all true

	# Commit settings
	git config --global commit.gpgsign true
	git config --global commit.verbose true

	# Delta pager settings: https://github.com/dandavison/delta 
	git config --global core.pager delta
	git config --global interactive.diffFilter "delta --color-only"
	git config --global delta.navigate true
	git config --global delta.light false

	# Diff settings
	git config --global diff.colorMoved default


.PHONY configure_fastfetch:
configure_fastfetch: ## Configure Fastfetch system information tool
	@echo "Configure Fastfetch"
	@mkdir -p ~/.config/fastfetch/assets
	@$(CURDIR)/link_config.sh "Fastfetch Config" "$(CURDIR)/config_files/fastfetch/config.jsonc" "~/.config/fastfetch/config.jsonc"
	@$(CURDIR)/link_config.sh "Fastfetch Asset" "$(CURDIR)/images/greek_fire_no_background.png" "~/.config/fastfetch/assets/greek_fire_no_background.png"


#                    ▄
#                   ▟█▙
#                  ▟███▙
#                 ▟█████▙
#                ▟███████▙
#               ▂▔▀▜██████▙
#              ▟██▅▂▝▜█████▙
#             ▟█████████████▙
#            ▟███████████████▙
#           ▟█████████████████▙
#          ▟███████████████████▙
#         ▟█████████▛▀▀▜████████▙
#        ▟████████▛      ▜███████▙
#       ▟█████████        ████████▙
#      ▟██████████        █████▆▅▄▃▂
#     ▟██████████▛        ▜█████████▙
#    ▟██████▀▀▀              ▀▀██████▙
#   ▟███▀▘                       ▝▀███▙
#  ▟▛▀                               ▀▜▙
#
# Arch Specific
# Logo: https://gist.github.com/LnLcFlx/18eb10bc74ed9e497d0fedc69468f933
# and https://www.reddit.com/r/archlinux/comments/g8iygf/arch_linux_logo_using_unicode_block_characters/

.PHONY link_umsm_default:
link_umsm_default: ## Link UWSM default configuration
	@$(CURDIR)/link_config.sh "UWSM Default Configuration" "$(CURDIR)/dot_config/uwsm/default" "~/.config/uwsm/default"
	@ls -lah ~/.config/uwsm/default


.PHONY arch_additional:
arch_additional: ## Install additional packages for Arch Linux
	@echo "Additional for Arch Installation"
	sudo pacman -Syy  # Update Packages
	sudo pacman -S micro # Micro editor
	sudo pacman -S git-delta

	# Was instructed to use yay:

	yay -S ttf-nerd-fonts-symbols-mono --noconfirm # Nerd Font Symbols Mono
	yay -S code-nerd-fonts --noconfirm # Nerd fonts
	yay -S enpass-bin --noconfirm # Enpass
	yay -S fish --noconfirm # Fish shell
	yay -S telegram-desktop --noconfirm # Telegram Desktop
	yay -S discord --noconfirm # Discord
	yay -Sy brave-bin --noconfirm # Brave Browser
	yay -Sy lollypop --noconfirm # Lollypop Player
	yay -S yt-dlp --noconfirm # Content Downloader
	yay -S hyprwhspr --noconfirm # Native speech-to-text for Linux
	yay -S yazi --noconfirm # Blazing fast terminal file manager


.PHONY arch_additional_development:
arch_additional_development: ## Install additional packages for Development in Arch Linux
	yay -S claude-code --noconfirm # Claude Code; using it a lot lately
	yay -S vscodium-bin --noconfirm # VSCodium is a community-driven, freely-licensed binary distribution of Microsoft’s editor VS Code.
	yay -S uv --noconfirm # Astral's uv for Python
	yay -S pycharm --noconfirm # Pycharm IDE
	yay -S render-cli-bin # Shop uses Render
	yay -S pre-commit --noconfirm # Pre Commit hools for Git
	yay -S bun --noconfirm # Bun JS Package Manager
	yay -S figlet --noconfirm # Using it for ASCII banners
	yay -S tmux --noconfirm # Our beloved multiplexer
	yay -S tennis --noconfirm # View csv files


.PHONY arch_additional_browsers:
arch_additional_browsers: ## Install additional Other Browsers for Arch Linux
	yay -S librewolf-bin --noconfirm # librewolf Browser, Firefox fork
	yay -S zen-browser-bin --noconfirm # Zen privacy oriented browser


.PHONY arch_additional_utilities:
arch_additional_utilities: ## Install additional utility packages for Arch Linux
	yay -S extra/wget --noconfirm # wget - Network utility to retrieve files from the web


.PHONY arch_clean_up:
arch_clean_up: ##  Remove support packages not referenced
	sudo pacman -Rns $$(pacman -Qdtq)


.PHONY omarchy_removals:
omarchy_removals: ## Remove packages installed from Omarchy where I use alternatives
	yay -R 1password-cli 1password-beta spotify


.PHONY omarchy_extra_themes:
omarchy_extra_themes: ## Install extra Omarchy themes
	@echo "Omarchy Extra Themes"
	omarchy-theme-install https://github.com/dotsilva/omarchy-purplewave-theme
	# A dark theme for Omarchy built on the Forest Night — Ethereal:
	omarchy theme install https://github.com/ForrestKnight/omarchy-forest-night-theme.git
	omarchy-theme-install https://github.com/Hydradevx/omarchy-azure-glow-theme
	omarchy-theme-install https://github.com/HANCORE-linux/omarchy-turbonite-theme
	# Black Sand: A cold, near-monochrome Omarchy theme drawn from a black volcanic beach under an overcast sky. https://github.com/pkovzz/omarchy-black-sand-theme
	omarchy theme install https://github.com/pkovzz/omarchy-black-sand-theme.git
	omarchy-theme-install https://github.com/vyrx-dev/omarchy-aamis-theme.git
	omarchy-theme-install https://github.com/HANCORE-linux/omarchy-blackturq-theme.git
	omarchy-theme-install https://github.com/signaldirective/rebel-rebel
	# Biscuit de Mar Dark: Biscuit de Mar Dark is an official Biscuit variant, adapted for Omarchy directly from its published Base16 palette
	omarchy theme install https://github.com/OldJobobo/omarchy-biscuit-de-mar-dark-theme

.PHONY omarchy_personal_preferences:
omarchy_personal_preferences: ## Configure Omarchy personal preferences
	@echo "Omarchy Personal Preferences"
	hyprwhspr mic-osd enable

	@$(CURDIR)/link_config.sh "Omarchy Screensaver" "$(CURDIR)/dot_config/omarchy/branding/screensaver.txt" "~/.config/omarchy/branding/screensaver.txt"


.PHONY omarchy_default_apps:
omarchy_default_apps: ## Set Omarchy default browser/terminal/editor (XDG handlers, not $BROWSER/$TERMINAL)
	@echo "Omarchy Default Apps"
	# Since Omarchy 4 ("Quarto") the keybindings resolve these through XDG,
	# not through the env vars in dot_config/uwsm/default:
	#   Super+Shift+B -> omarchy-launch-browser -> xdg-settings default-web-browser
	#   Super+Return  -> xdg-terminal-exec       -> ~/.config/xdg-terminals.list
	omarchy default browser brave     # writes ~/.config/mimeapps.list
	omarchy default terminal ghostty  # writes ~/.config/xdg-terminals.list
	@omarchy default browser
	@omarchy default terminal


.PHONY omarchy_keyboard_layout:
omarchy_keyboard_layout: ## Link Hyprland input config (UK + Greek; the Alt+Shift toggle lives in omarchy_personal_bindings)
	@$(CURDIR)/link_config.sh "Omarchy Keyboard Layout" "$(CURDIR)/dot_config/hypr/input.lua" "~/.config/hypr/input.lua"
	@hyprctl reload >/dev/null 2>&1 || true
	@hyprctl getoption input:kb_layout 2>/dev/null | head -1
	@hyprctl getoption input:kb_options 2>/dev/null | head -1


.PHONY omarchy_personal_bindings:
omarchy_personal_bindings: ## Configure Omarchy Personal Key Bindings
	@$(CURDIR)/link_config.sh "Omarchy Personal Key Bindings" "$(CURDIR)/dot_config/hypr/bindings.lua" "~/.config/hypr/bindings.lua"
	@hyprctl reload >/dev/null 2>&1 || true
	@hyprctl configerrors


.PHONY omarchy_screenshot_colours:
omarchy_screenshot_colours: ## Link Omasnap screenshot annotation colours (purple default)
	@$(CURDIR)/link_config.sh "Omasnap Configuration" "$(CURDIR)/dot_config/omasnap/omasnap.conf" "~/.config/omasnap/omasnap.conf" --mkdir


.PHONY omarchy_all:
omarchy_all: arch_additional \
	arch_additional_utilities \
	arch_additional_development \
	arch_additional_browsers \
	omarchy_removals \
	link_umsm_default \
	omarchy_default_apps \
	omarchy_keyboard_layout \
	omarchy_extra_themes \
	omarchy_personal_bindings \
	omarchy_screenshot_colours \
	omarchy_personal_preferences ## All Omarchy entries

#     _    _ _
#    / \  | | |
#   / _ \ | | |
#  / ___ \| | |
# /_/   \_\_|_|
# 
# All

.PHONY all:
all: omarchy_all \
	bash_configuration \
	link_starship_configuration \
	link_ghostty_configuration \
	link_fish_configuration \
	link_tmux_configuration \
	link_code_configuration \
	link_micro_configuration \
	link_claude_code_configuration \
	git_config \
	configure_fastfetch	## Make "all" Makefile entries
	@echo 'End of make all Makefile entries'
