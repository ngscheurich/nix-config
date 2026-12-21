#!/usr/bin/env bash

# Initializes my Nix config
#
# Usage:
#   bash -c "$(curl -fsLS https://raw.githubusercontent.com/ngscheurich/nix-config/main/init.sh)"

set -euo pipefail

version="1.0.0"
gum_version="2.0.1"
repo_url="https://github.com/ngscheurich/nix-config.git"
repo_ssh_url="git@github.com:ngscheurich/nix-config.git"
repo_raw_url="https://raw.githubusercontent.com/ngscheurich/nix-config/main"
config_dir="/etc/nix-darwin"
default_host="joulie"
homebrew_bin="/opt/homebrew/bin"
nix_daemon_profile="/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh"
gum=""
workdir=""
host=""

# Helpers ------------------------------------------------------------------ {{{
log() {
  local level="$1"
  shift
  if [ -x "$gum" ]; then
    "$gum" log --structured --time timeonly -l "$level" "$@"
  else
    echo "[$level]" "$@"
  fi
}

raise() {
  log fatal "$1"
  exit 1
}

cleanup() {
  if [ -n "$workdir" ]; then rm -rf "$workdir"; fi
}

check_platform() {
  case "$(uname)-$(uname -m)" in
  Darwin-arm64) gum_platform="Darwin_arm64" ;;
  # The config has no Linux or Intel Mac hosts, so stop before changing anything
  *) raise "Unsupported platform: $(uname) $(uname -m)" ;;
  esac
}

check_prereqs() {
  command -v curl >/dev/null 2>&1 || raise "curl is required but was not found"
}

wait_user() {
  echo "$1"
  read -r _
}

confirm() {
  local answer
  if [ -x "$gum" ]; then
    "$gum" confirm "$1"
  else
    printf "%s [y/N] " "$1"
    read -r answer
    case "$answer" in
    [yY]*) return 0 ;;
    *) return 1 ;;
    esac
  fi
}

greeting() {
  local intro title version_label

  # Not $(cat <<EOF): the bash 3.2 that ships with macOS can't parse an
  # apostrophe in a heredoc inside $( )
  IFS= read -r -d '' intro <<'EOF' || true
# Greetings, wanderer.

You’ve stumbled upon my computer setup script.

## What this script does

This is an automation script that helps me configure my computer systems.
Namely, it:

1. Installs dependencies for this script to run
2. Installs the macOS command line developer tools and Homebrew
3. Installs Nix
4. Initializes and applies my current Nix config

Sign in to the App Store first, so that its apps can be installed.

## Idempotency

The script attempts to check for and skip any steps that have already
been completed, so don't be (too) wary about running it multiple times.

## Cleanup

The script will make a temporary directory for any files it needs to
create or download, and it will try to clean it up.
EOF

  if [ -x "$gum" ]; then
    title="$("$gum" style --bold "❄️ ngscheurich/nix-config")"
    version_label="$("$gum" style --foreground 212 "v$version")"

    "$gum" style \
      --border-foreground 238 --border double --align center \
      --width 40 --margin "1 1" --padding "1 1" \
      "$title" "$version_label"

    "$gum" format <<<"$intro"
  else
    echo "❄️ ngscheurich/nix-config v$version"
    echo ""
    echo "$intro"
  fi

  echo ""
  confirm "Shall we proceed?" || exit 0
}

farewell() {
  local fastfetch
  fastfetch="/etc/profiles/per-user/$(id -un)/bin/fastfetch"
  echo ""
  log info "All done! Open a new terminal to pick up the new environment."
  if [ -x "$fastfetch" ] && confirm "Show system info?"; then
    "$fastfetch"
  fi
}
# }}}

# Hostname ----------------------------------------------------------------- {{{
# A host is valid if the config has a hosts/<name>.nix file for it
host_exists() {
  [[ "$1" =~ ^[a-z0-9][a-z0-9-]*$ ]] || return 1
  if [ -d "${config_dir}/hosts" ]; then
    [ -f "${config_dir}/hosts/$1.nix" ]
  else
    curl -fsSL -o /dev/null "${repo_raw_url}/hosts/$1.nix" 2>/dev/null
  fi
}

ask_host() {
  while true; do
    if [ -x "$gum" ]; then
      host="$("$gum" input --header "Hostname for this machine" --value "$default_host")" || exit 0
    else
      printf "Hostname for this machine [%s]: " "$default_host"
      read -r host
    fi
    host="${host:-$default_host}"

    if host_exists "$host"; then break; fi
    log error "No configuration found for that host" host "$host"
  done
  log info "Using host configuration" host "$host"
}
# }}}

# Gum ---------------------------------------------------------------------- {{{
install_gum() {
  local release archive url file
  release="gum_${gum_version}_${gum_platform}"
  archive="${release}.tar.gz"

  if command -v gum >/dev/null 2>&1; then
    gum="$(command -v gum)"
  else
    log info "🎀 Installing gum..."
    url="https://github.com/charmbracelet/gum/releases/download/v${gum_version}"
    for file in "$archive" checksums.txt; do
      curl -fsSL -o "${workdir}/${file}" "${url}/${file}"
    done

    # Check only the archive's own line, and fail if it doesn't match
    (cd "$workdir" && grep "  ${archive}\$" checksums.txt | shasum -a 256 -c - >/dev/null) ||
      raise "Gum archive could not be verified"

    tar xzf "${workdir}/${archive}" -C "$workdir"
    gum="${workdir}/${release}/gum"
  fi
}
# }}}

# macOS command line developer tools --------------------------------------- {{{
install_macos_dev_tools() {
  local icon="🛠️"
  if xcode-select --print-path >/dev/null 2>&1; then
    log info "${icon}  Developer tools detected" path "$(xcode-select --print-path)"
  else
    log info "${icon}  Requesting developer tools install..."
    # Fails if an install was already requested, which is fine
    xcode-select --install >/dev/null 2>&1 || true
    until xcode-select --print-path >/dev/null 2>&1; do
      wait_user "Press Return when the developer tools have finished installing..."
    done
  fi
}
# }}}

# Homebrew ----------------------------------------------------------------- {{{
install_homebrew() {
  local icon="🍺"
  if [ -x "${homebrew_bin}/brew" ]; then
    log info "${icon} Homebrew detected" path "$homebrew_bin"
  else
    log info "${icon} Installing Homebrew..."
    /bin/bash -c \
      "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi

  # The shell config is managed by Nix, so only set up this process
  eval "$("${homebrew_bin}/brew" shellenv)"
}
# }}}

# Nix ---------------------------------------------------------------------- {{{
load_nix() {
  if [ -e "$nix_daemon_profile" ]; then
    set +u
    # shellcheck disable=SC1090
    . "$nix_daemon_profile"
    set -u
  fi
}

install_nix() {
  local icon="❄️ "
  load_nix
  if command -v nix >/dev/null 2>&1; then
    log info "${icon} Nix detected" path "$(command -v nix)"
  else
    log info "${icon} Installing Nix..."
    curl --proto '=https' --tlsv1.2 -fsSL -o "${workdir}/install-nix" https://nixos.org/nix/install
    sh "${workdir}/install-nix"
    load_nix
    command -v nix >/dev/null 2>&1 || raise "Nix was installed but is not on the PATH"
  fi
}

clone_config() {
  if [ -d "${config_dir}/.git" ]; then
    log info "🎒 Config detected" path "$config_dir"
  else
    log info "🎒 Cloning config..."
    # Owned by you, so it can be edited and pulled without sudo
    sudo mkdir -p "$config_dir"
    sudo chown "$(id -u):$(id -g)" "$config_dir"
    # git refuses to clone into a directory that isn't empty
    git clone "$repo_url" "$config_dir"
    # Cloned over HTTPS because a new machine has no SSH key yet, but use SSH
    # from here on
    git -C "$config_dir" remote set-url origin "$repo_ssh_url"
  fi
}

apply_config() {
  local rebuild=/run/current-system/sw/bin/darwin-rebuild
  log info "🎒 Applying config..." host "$host"

  if [ -x "$rebuild" ]; then
    sudo "$rebuild" switch --flake "${config_dir}#${host}"
  else
    # First run: darwin-rebuild isn't installed yet, so run the version of
    # nix-darwin that the config's flake uses
    sudo "$(command -v nix)" --extra-experimental-features "nix-command flakes" \
      run --inputs-from "$config_dir" "nix-darwin#darwin-rebuild" -- \
      switch --flake "${config_dir}#${host}"
  fi
}
# }}}

# ==============================================================================
# Main
# ------------------------------------------------------------------------------
main() {
  check_platform
  check_prereqs

  trap cleanup EXIT
  workdir="$(mktemp -d)"

  install_gum
  greeting
  ask_host

  install_macos_dev_tools
  install_homebrew
  install_nix
  clone_config
  apply_config

  farewell
}

main

# vim:ft=sh:fdm=marker:fdl=0
