#!/bin/sh
# Check a commit message (in CI: the PR title). release-please computes the
# version and the release notes from the subject, so the subject must be a
# Conventional Commit: type, optional scope, optional "!", ": ", description.
set -eu

subject=$(git stripspace --strip-comments <"$1" | head -n 1)

if ! printf '%s\n' "$subject" | grep -Eq '^[a-z]+(\([^()]+\))?!?: [^ ]'; then
	printf 'Not a Conventional Commit: %s\n' "$subject" >&2
	printf 'See https://www.conventionalcommits.org/en/v1.0.0/\n' >&2
	exit 1
fi
