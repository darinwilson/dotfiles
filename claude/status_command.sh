#!/bin/bash

# Claude Code Status Line Script
# Displays: context % | model | branch | current dir

# Read JSON input from stdin
input=$(cat)

# Extract values from JSON
dir=$(echo "$input" | jq -r '.workspace.current_dir')
model=$(echo "$input" | jq -r '.model.display_name')
remaining=$(echo "$input" | jq -r '.context_window.remaining_percentage // empty')

# Get directory name and git branch
dir_name=$(basename "$dir")
branch=$(git -C "$dir" --no-optional-locks branch --show-current 2>/dev/null)

# Calculate context used percentage
used_int=$([ -n "$remaining" ] && printf "%.0f" "$(echo "100 - $remaining" | bc)" || echo "0")

# Determine context color based on usage
if [ "$used_int" -lt 50 ]; then
  ctx_color="\033[38;5;34m"
elif [ "$used_int" -lt 80 ]; then
  ctx_color="\033[38;5;220m"
else
  ctx_color="\033[38;5;196m"
fi

# Build output string
if [ -n "$remaining" ]; then
  output="${ctx_color}Context: ${used_int}%\033[0m"
  output="${output} | \033[38;5;167m${model}\033[0m"
  [ -n "$branch" ] && output="${output} | \033[38;5;73m${branch}\033[0m"
  output="${output} | \033[38;5;68m${dir_name}\033[0m"
else
  output="\033[38;5;167m${model}\033[0m"
  [ -n "$branch" ] && output="${output} | \033[38;5;73m${branch}\033[0m"
  output="${output} | \033[38;5;68m${dir_name}\033[0m"
fi

# Print the status line
printf "%b" "$output"
