#!/usr/bin/env bash

# Stow Dotfiels
run_stow_setup() {

  # Checks if the dir even exsists
  if [[ ! -d "$DTFD" ]]; then
    log "Dotfiles directory not found at $DTFD."
    return 0
  fi
  # checks if stow is installed
  if ! command -v stow &>/dev/null; then
    log 'Installing GNU Stow...'
    sudo pacman -S --needed --noconfirm stow 2>&1 | tee -a "$LF" || {
      log 'Failed to install GNU Stow.'
      return 1
    }
  fi

  pushd "$DTFD" >/dev/null || return 1

  local -a pfile=() pmdir=() #ffile is filtierd file. f at the beggining means filtiered and p means plain/filtiered. arrays store data
  mapfile -d '' pfile < <(find . -maxdepth 1 -type f -print0)
  mapfile -d '' pmdir < <(find . -maxdepth 2 -type d -print0)
  local file dir dir1 item item1
  local -a ffile=() fmdir=() rmdir=()

  # Uses the array to see if $HOME has the same file, if it does it puts it into ffile to be used in the dleation script
  for file in "${pfile[@]}"; do
    if [[ -e "$HOME/${file#./}" || -L "$HOME/${file#./}" ]]; then
      ffile+=("${file#./}")
    fi
  done

  for dir in "${pmdir[@]:1}"; do
    if [[ -e "$HOME/${dir#./}" || -L "$HOME/${dir#./}" ]]; then
      fmdir+=("${dir#./}")
    fi
  done
  for dir1 in "${fmdir[@]}"; do
    if [[ "$dir1" == ?*/* ]]; then
      rmdir+=("$dir1")
    fi
  done

  # Deleate similairties in ffile with a failsafe for empty-string cases
  for item in "${ffile[@]}"; do
    [[ -n "$item" && "$item" != /* ]] || {
      printf 'Failed: %q\n' "$item" >&2
      continue
    }
    rm -rf "$HOME/$item"
  done

  for item1 in "${rmdir[@]}"; do
    [[ -n "$item1" && "$item1" != /* ]] || {
      printf 'Failed: %q\n' "$item1" >&2
      continue
    }
    rm -rf "$HOME/$item1"
  done

  # Actually stowing the files
  log 'Stowing dotfiles...'
  stow -R -t "$HOME" . 2>&1 | tee -a "$LF"
  local rc=${PIPESTATUS[0]}

  popd >/dev/null || true

  if ((rc == 0)); then
    log 'Dotfiles stowed successfully.'
  else
    log "Stow encountered an error (exit $rc)."
  fi
  return "$rc"
}

run_stow_setup

# Debug Section (printing outputs to see intended paths)
#printf 'rm -rf %q\n' "${ffile[@]/#/$HOME/}"
#printf 'pfile: %s\n' "${pfile[@]}"
#printf 'ffile: %s\n' "${ffile[@]}"
#printf 'pmdir: %s\n' "${pmdir[@]}"
#printf 'fmdir: %s\n' "${fmdir[@]}"
#printf 'rmdir: %s\n' "${rmdir[@]}"
#printf 'rm -rf %q\n' "${rmdir[@]/#/$HOME/}"
