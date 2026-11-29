#!/usr/bin/env bash
# Runs the deck's demo and clears the picker built live between takes. A slide
# calls it from hidden lines of a code block marked +exec +acquire_terminal:
# Ctrl+E hands the slide's terminal to a demo shell, and Ctrl+D in it brings the
# slide back.
#
#   ./demo.sh shell <<'EOF'           the presenter's regular zsh in the dotfiles
#   bat ;;dot                         repo, with the slide's commands waiting at
#   curl -sI   # a cue                one prompt after another, each cut at its
#   # a cue alone, never typed        first ;; (AutoKey only sees real keys, so
#   EOF                               the presenter types the trigger)
#   ./demo.sh built                   exits 0 while a take's picker is in place,
#                                      1 when the next take can start
#   ./demo.sh unbuild                 moves that picker to .takes/
set -euo pipefail

dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
repo="${HOME}/dev/dotfiles"
phrases="${HOME}/.config/autokey/data/My Phrases"
list="${VALUE_SETS_DIR:-${HOME}/.config/value-sets}/docs"
takes="${dir}/.takes"

# Starts the demo shell with the slide's commands queued at the prompt. They
# arrive on stdin, so the shell reads its keys from the terminal.
shell() {
	cd "${repo}"
	DEMO_PRELOAD="$(preload)" ZDOTDIR="${dir}/zdot" exec zsh -i </dev/tty
}

# The slide's commands, one per line: each cut at its first ;; and before a
# "  # cue", and ending in a space so the next key starts a new word. A line
# that is only a cue is for the viewer and never reaches the prompt.
preload() {
	local line text cut=';;'
	while IFS= read -r line; do
		[[ ${line} == '#'* ]] && continue
		text="${line%%"${cut}"*}"
		text="${text%%  #*}"
		text="${text%"${text##*[! ]}"}"
		printf '%s \n' "${text}"
	done
}

# The files a take leaves, one per line: the docs list, and the AutoKey script
# that runs the picker on it with its settings. Entries kept in the dotfiles are
# links, so only plain files count as built by hand.
take_files() {
	local py json
	if [[ -f ${list} && ! -L ${list} ]]; then
		printf '%s\n' "${list}"
	fi
	for py in "${phrases}"/*.py; do
		[[ -f ${py} && ! -L ${py} ]] || continue
		grep -qE '__value_picker\.sh", *"docs"' "${py}" || continue
		printf '%s\n' "${py}"
		json="${phrases}/.$(basename "${py}" .py).json"
		if [[ -f ${json} && ! -L ${json} ]]; then
			printf '%s\n' "${json}"
		fi
	done
}

# Whether a take's picker is still in place.
built() {
	[[ -n $(take_files) ]]
}

# Moves a take's files aside, so nothing typed live is lost. AutoKey watches its
# folder and drops the trigger by itself, with no restart.
unbuild() {
	local files file take
	files="$(take_files)"
	[[ -n ${files} ]] || return 0
	take="${takes}/$(date +%Y%m%d-%H%M%S)"
	mkdir -p "${take}"
	while IFS= read -r file; do
		mv -- "${file}" "${take}/"
	done <<<"${files}"
	printf '\e[32m✓ %s\e[0m\n' "take moved to ${take}"
}

case "${1:-}" in
shell | preload | built | unbuild) "$1" ;;
*)
	printf 'usage: demo.sh shell|preload|built|unbuild\n' >&2
	exit 2
	;;
esac
