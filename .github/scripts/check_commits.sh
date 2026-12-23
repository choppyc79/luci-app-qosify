#!/bin/sh
# Commit message checks modelled on openwrt/luci's FormalityCheck.
# Usage: check_commits.sh <base-sha> <head-sha>
#   fails: empty body, subject over 80 characters, body line over 100
#   warns: subject over 60 characters, missing Signed-off-by

set -u

base=${1:?usage: check_commits.sh <base> <head>}
head=${2:?usage: check_commits.sh <base> <head>}
rc=0

commits=$(git rev-list --no-merges "$base..$head") || exit 1
for c in $commits; do
	subject=$(git log -1 --format=%s "$c")
	body=$(git log -1 --format=%b "$c")
	short=$(git rev-parse --short "$c")

	if [ ${#subject} -gt 80 ]; then
		echo "::error::$short: subject is ${#subject} characters (max 80): $subject"
		rc=1
	elif [ ${#subject} -gt 60 ]; then
		echo "::warning::$short: subject is ${#subject} characters (aim for 60): $subject"
	fi

	if [ -z "$body" ]; then
		echo "::error::$short: commit message needs a body: $subject"
		rc=1
	fi

	if ! printf '%s\n' "$body" | grep -q '^Signed-off-by: .* <.*@.*>$'; then
		echo "::warning::$short: no Signed-off-by line (use git commit --signoff): $subject"
	fi

	long=$(printf '%s\n' "$body" | awk 'length($0) > 100 && $0 !~ /^[A-Za-z-]+: / && $0 !~ /https?:\/\// { n++ } END { print n + 0 }')
	if [ "$long" -gt 0 ]; then
		echo "::error::$short: $long body line(s) over 100 characters"
		rc=1
	fi
done

exit "$rc"
