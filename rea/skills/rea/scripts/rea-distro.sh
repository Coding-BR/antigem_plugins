# Helpers for identifying the Linux distribution used by the installer.
# Read ID itself, never ID_LIKE: Debian and Ubuntu use different repositories.
rea_os_field() {
    local field=$1 release=${2:-/etc/os-release}
    [ -r "$release" ] || return 1
    (
        ID= VERSION_ID=
        . "$release"
        case "$field" in
            ID) [ -n "${ID:-}" ] && printf '%s\n' "$ID" ;;
            VERSION_ID) [ -n "${VERSION_ID:-}" ] && printf '%s\n' "$VERSION_ID" ;;
            *) return 1 ;;
        esac
    )
}

rea_repo_target() {
    local distro=$1 version=$2
    [[ "$version" =~ ^[0-9]+([.][0-9]+)?$ ]] || return 1
    case "$distro" in
        ubuntu) printf 'xUbuntu_%s\n' "$version" ;;
        debian) printf 'Debian_%s\n' "$version" ;;
        *) return 1 ;;
    esac
}
