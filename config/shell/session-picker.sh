#!/usr/bin/env bash
set -u

_MENU_LINES=13

_clear_menu() {
    # Move cursor up _MENU_LINES lines and clear from there down
    printf "\033[%dA\033[J" "$_MENU_LINES" >&2
}

_graphical_session() {
    local secs=$1
    shift
    tput civis; trap 'tput cnorm' EXIT
    while (( secs > 0 )); do
        local label="seconds"
        (( secs == 1 )) && label="second"
        printf "\r\033[K\033[32mStarting graphical session in \033[33m%d\033[32m %s...\033[0m" "$secs" "$label"
        sleep 1
        secs=$(( secs - 1 ))
    done
    echo
    exec "$@"
}

_pick_session() {
    printf "\n\033[1;90m──────────────────────────\033[0m\n"  >&2
    printf   "\033[1;37m  Select a session\033[0m\n"          >&2
    printf   "\033[1;90m──────────────────────────\033[0m\n"  >&2
    printf "\n"                                                >&2
    printf "  \033[1;36m1)\033[0m  TTY\n"                     >&2
    printf "  \033[1;36m2)\033[0m  Hyprland\n"                >&2
    printf "  \033[1;36m3)\033[0m  niri\n"                    >&2
    printf "\n"                                                >&2
    printf "\033[1;90m──────────────────────────\033[0m\n"    >&2
    printf "\033[2m  1 / 2 / 3  or  Enter → niri\033[0m\n"   >&2
    printf "\033[1;90m──────────────────────────\033[0m\n"    >&2
    printf "\n"                                                >&2

    local key
    IFS= read -r -s -n1 key </dev/tty

    case "$key" in
        1)        echo "tty"      ;;
        2)        echo "hyprland" ;;
        3)        echo "niri"     ;;
        $'\n'|'') echo "niri"     ;;
        *)        echo "tty"      ;;
    esac
}

if [[ -z "${DISPLAY-}" ]] && [[ "${XDG_VTNR-0}" -eq 1 ]]; then
    session=$(_pick_session)
    _clear_menu
    echo

    case "$session" in
        niri)     _graphical_session 3 niri-session ;;
        hyprland) _graphical_session 3 start-hyprland ;;
        *)        printf "\033[2mStaying in TTY.\033[0m\n" ;;
    esac
fi
