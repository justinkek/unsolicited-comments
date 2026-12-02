#!/usr/bin/env bash

payload="$(cat)"

. "$(dirname "$0")/lib/settings.sh"
. "$(dirname "$0")/lib/say.sh"

rules="$(plugin_folder rules)/comments.md"
[ -f "$rules" ] || exit 0

hook_say "$(hook_event_of "$payload")" < "$rules"
