set shell := ["bash", "-cu"]
set windows-shell := ["pwsh", "-Command"]

oxfmt := "pnpm exec oxfmt"
oxlint := "pnpm exec oxlint"

tsc := "pnpm exec tsc"

publish := "pnpm publish --access public"

# Default action
_:
    just --list -u

# Install
i:
    pnpm install

# Format code
fmt:
    {{oxfmt}}

# Lint code with ls-lint
ls-lint:
    ls-lint -config ./.ls-lint.yaml

# Lint code with ls-lint
lslint: ls-lint

# Lint code with typos-cli
typos:
    typos

# Lint code with type check
lint:
    {{oxlint}} --fix --fix-suggestions --fix-dangerously

# Run tests
test:
    pnpm -r --filter './tests/*' exec {{tsc}} -p tsconfig.json --noEmit
    pnpm -r --filter './tests/*' exec {{tsc}} -p tsconfig.lib.json --noEmit

# Check code
check: fmt ls-lint typos lint test

# Bump package versions
ver VERSION:
    pnpm version \
        --no-git-tag-version \
        --no-commit-hooks \
        --no-git-checks \
        --allow-same-version \
        --recursive \
        {{VERSION}}

# Publish as dry-run
publish-try:
    cd ./package && {{publish}} --dry-run

# Publish
publish:
    cd ./package && {{publish}}

# Clean everything (Linux)
clean-all-linux:
    rm -rf ./tests/*/node_modules

    rm -rf ./node_modules

# Clean everything (macOS)
clean-all-macos: clean-all-linux

# Clean everything (Windows)
clean-all-windows:
    if (Test-Path "./tests/*/node_modules") { Remove-Item -Recurse -Force "./tests/*/node_modules" }

    if (Test-Path "./node_modules") { Remove-Item -Recurse -Force "./node_modules" }

# Clean everything
clean-all:
    just clean-all-{{os()}}
