#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
. "$here/../skills/rea/scripts/rea-distro.sh"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
printf 'ID=debian\nID_LIKE=ubuntu\nVERSION_ID="13"\n' > "$tmp/debian"
printf 'ID=ubuntu\nID_LIKE=debian\nVERSION_ID="24.04"\n' > "$tmp/ubuntu"
printf 'ID=debian\n' > "$tmp/no-version"
[ "$(rea_os_field ID "$tmp/debian")" = debian ]
[ "$(rea_repo_target "$(rea_os_field ID "$tmp/debian")" "$(rea_os_field VERSION_ID "$tmp/debian")")" = Debian_13 ]
[ "$(rea_repo_target "$(rea_os_field ID "$tmp/ubuntu")" "$(rea_os_field VERSION_ID "$tmp/ubuntu")")" = xUbuntu_24.04 ]
! rea_os_field VERSION_ID "$tmp/no-version" >/dev/null
! rea_repo_target unknown 13 >/dev/null
! rea_repo_target debian '../13' >/dev/null
printf 'Distribution detection tests passed\n'
