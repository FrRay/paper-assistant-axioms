#!/usr/bin/env bash

declare -A SKILLS=(
  [paper-assistant-axioms]="skills/paper-assistant-axioms/SKILL.md"
)

if [[ $# -eq 0 ]]; then
  echo "Usage: source ./skill.sh <skill-name>"
  echo "Available skills: ${!SKILLS[@]}"
else
  echo "${SKILLS[$1]}"
fi
