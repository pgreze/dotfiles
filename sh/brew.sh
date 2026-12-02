###
### Brew configuration
###

# Inspired by https://github.com/Homebrew/homebrew-cask/blob/master/CONTRIBUTING.md#adding-a-cask
brew_checkout() {
    cd $(brew --repository)/Library/Taps/homebrew/homebrew-cask
    local github_user=$(whoami)
    if [ $(git remote show | grep "$github_user" | wc -l) = 0 ]; then
        git remote add "$github_user" "git@github.com:${github_user}/homebrew-cask.git"
    fi
    echo "Contributing guide:"
    echo "  https://github.com/Homebrew/homebrew-cask/blob/master/CONTRIBUTING.md#adding-a-cask"
    echo "To add a new cask, see:"
    echo "  https://github.com/Homebrew/homebrew-cask/blob/master/doc/development/adding_a_cask.md"
    echo "To bump a cask version, use:"
    echo "  brew bump-cask-pr --version <new_version> <outdated_cask>"
}

# Reinstall unpinned formulae whose declared dependencies drifted from their
# installed receipt (e.g. Python bump via bottle rebuild without a revision bump).
brew_reinstall_drifted() {
    local output
    output=$(brew info --json=v2 --installed | python3 -c '
import json, sys
for f in json.load(sys.stdin)["formulae"]:
    if not f["installed"] or f.get("pinned"):
        continue
    want = set(f.get("dependencies") or [])
    have = {d["full_name"] for d in (f["installed"][-1].get("runtime_dependencies") or [])}
    if want - have:
        print(f["full_name"])
') || return $?

    [ -z "$output" ] && return 0

    local drifted=()
    local formula
    while IFS= read -r formula; do
        [ -n "$formula" ] && drifted+=("$formula")
    done <<< "$output"

    echo "Reinstalling formulae with drifted dependencies: ${drifted[*]}"
    brew reinstall --no-ask "${drifted[@]}"
}

# Enhanced oh-my-zsh bubu (default: brew update && brew upgrade):
# - lists outdated packages before upgrading (brew outdated)
# - skips confirmation prompts (--no-ask)
# - reinstalls formulae with drifted dependencies (brew_reinstall_drifted)
# - removes orphaned dependencies and old downloads (brew autoremove && brew cleanup)
alias bubu="brew update && brew outdated && brew upgrade --no-ask && brew_reinstall_drifted && brew autoremove && brew cleanup"
