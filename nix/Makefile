# On change
rebuild-darwin: format
	sudo SIGNING_KEY="72B77F06DE96FEE0" darwin-rebuild --impure switch --flake ~/.config/nix/darwin
	# make yabai
	make fix-permissions
	# skhd doesn't reload /etc/skhdrc when the symlink target changes
	launchctl kickstart -k gui/$$(id -u)/org.nixos.skhd
	make claude-plugins
	make openspec-skills

# First installation
build-darwin:
	sudo nix run nix-darwin/nix-darwin-26.11#darwin-rebuild -- switch

rebuild-linux: format
	SYSTEM="Linux" SIGNING_KEY="5DFF6D1F2B08D962" home-manager --impure switch --flake ~/.config/nix/linux
	make claude-plugins
	make openspec-skills

update-darwin: update-channels
	nix-channel --update
	nix flake update --flake ~/.config/nix/darwin

update-linux: update-channels
	nix flake update --flake ~/.config/nix/linux

update-channels:
	nix-channel --update

CLAUDE_MARKETPLACE := $(CURDIR)/modules/claude/marketplace

# ~/bin/claude refuses to run without CLAUDE_CONFIG_DIR; plugin state lives in
# ~/.claude/plugins and is symlinked into every profile, so install there once.
claude-plugins: export CLAUDE_CONFIG_DIR ?= $(HOME)/.claude
claude-plugins:
	claude plugin marketplace update dotfiles 2>/dev/null || claude plugin marketplace add $(CLAUDE_MARKETPLACE)
	for p in $$(jq -r '.plugins[].name' $(CLAUDE_MARKETPLACE)/.claude-plugin/marketplace.json); do \
		claude plugin install $$p@dotfiles --scope user; \
	done

# Global init still scaffolds openspec/ in the target path, so keep that out of the repo.
openspec-skills:
	mkdir -p $(HOME)/.cache/openspec-global
	openspec init --tools claude --scope global --no-animation $(HOME)/.cache/openspec-global >/dev/null

format:
	find . -name '*.nix' | xargs nixfmt

# Seems to be needed for yabai scripting addition to work
yabai:
	sudo yabai --load-sa

fix-permissions:
	# there is some weird behaviour with loading my `~/.zshrc` file, this seems to fix it
	sudo touch ~/.zshrc
	sudo chown -R maex:staff ~/.config/nvim
	sudo chown -R maex:staff ~/.local
