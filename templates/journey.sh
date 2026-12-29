#!/usr/bin/env bash
# Prints the journey map for a divider slide: chapters already covered in
# green, the current one in yellow, the rest dimmed. Between two covered
# chapters stands the link that led from one to the next.
#
#   ./journey.sh 3
#
# Rename the chapters to match the deck's divider slides, in order. Then write
# one link for each step: what the chapter gave, and what it left open for the
# next one. Read from top to bottom, the map tells the story of the talk, and
# narrative.md has the same lines.
set -euo pipefail

current="${1:?usage: journey.sh <chapter number>}"
chapters=("why it matters" "basic concepts" "the solution" "getting started")
links=(
	"the problem is clear, and its parts have no names yet"
	"the parts have names, and nothing connects them"
	"it works here, and it has to work in another setup"
)

# presenterm drops the bright ANSI colors 90 to 97, so the dim grey is RGB.
dim='\e[38;2;128;128;128m'

for i in "${!chapters[@]}"; do
	n=$((i + 1))
	if ((n > 1 && n <= current)); then
		printf '  \e[32m│\e[0m  %b%s\e[0m\n' "$dim" "${links[i - 1]:-}"
	elif ((n > 1)); then
		printf '  %b│\e[0m\n' "$dim"
	fi
	if ((n < current)); then
		printf '  \e[32m✓  %s\e[0m\n' "${chapters[i]}"
	elif ((n == current)); then
		printf '  \e[1;33m▶  %s\e[0m\n' "${chapters[i]}"
	else
		printf '  %b·  %s\e[0m\n' "$dim" "${chapters[i]}"
	fi
done
