set unstable := true
set positional-arguments := true

# Default recipe
default: lint

# --- Setup ---

# Set up development environment
setup: prek-install vale-sync

# Set up a worktree
setup-worktree: vale-sync

# Install Homebrew dependencies from Brewfile
install-brew:
    brew bundle check || brew bundle install

# --- Format ---

# Format code
format: format-config format-docs

# Format configuration files
format-config *args:
    biome format --write {{ if args == "" { "." } else { args } }}

# Format documentation
format-docs *args:
    just format-markdown {{ args }}

# Format Markdown files
format-markdown *args:
    rumdl fmt {{ if args == "" { "." } else { args } }}

# --- Fix ---

# Fix code issues
fix: fix-config fix-docs

# Fix configuration files
fix-config *args:
    biome check --write {{ if args == "" { "." } else { args } }}

# Fix documentation
fix-docs *args:
    just fix-markdown {{ args }}

# Fix Markdown files
fix-markdown *args:
    rumdl check --fix {{ if args == "" { "." } else { args } }}

# --- Lint ---

# Run all linters
lint: lint-docs lint-config lint-spelling

# Lint configuration files
lint-config: lint-json lint-yaml

# Lint documentation
lint-docs *args:
    just lint-markdown {{ args }}
    just lint-prose {{ args }}
    just lint-spelling {{ args }}

# Lint JSON files
lint-json *args:
    biome check --files-ignore-unknown=true {{ if args == "" { "." } else { args } }}

# Lint Markdown files
lint-markdown *args:
    rumdl check {{ if args == "" { "." } else { args } }}

# Lint prose in Markdown files
lint-prose *args:
    vale {{ if args == "" { "." } else { args } }}

# Check spelling
lint-spelling *args:
    cspell {{ if args == "" { "." } else { args } }}

# Lint YAML files
lint-yaml *args:
    yamllint --strict {{ if args == "" { "." } else { args } }}

# --- Quality gates ---

# Check that everything is ready for commit
check: format fix lint

# --- Utilities ---

# Run pre-commit hooks on changed files
prek:
    prek

# Run pre-commit hooks on all files
prek-all:
    prek run --all-files

# Install pre-commit hooks
prek-install:
    prek install -t commit-msg -t pre-commit

# Sync Vale styles and dictionaries
vale-sync:
    vale sync

# Generate full changelog
generate-changelog:
    cog changelog | { echo "# Changelog"; cat; } | rumdl check -d MD024 --fix --stdin > CHANGELOG.md

# Preview changelog since last release
preview-changelog:
    cog changelog --at $(git describe --tags)..HEAD -t full_hash | rumdl check -d MD041 --fix --stdin

# Generate release notes
[script]
generate-release-notes version="":
    v=$([[ -n "{{ version }}" ]] && echo "v{{ version }}" || echo "..$(git rev-parse HEAD)" )
    cog changelog --at $v -t full_hash | rumdl check -d MD024,MD041 --isolated --fix --stdin
