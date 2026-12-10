#!/usr/bin/env bash
cd "@INSTALL_DIR@" || exit 1

PROCESS='@PROCESS@'
COMMANDS=(start stop restart status lock settings game-mode setup help)

running() { pgrep -f "$PROCESS" >/dev/null; }

start_shell() {
    if running; then
        echo "vyrn-shell is already running (use: vyrn-shell restart)"
        return 0
    fi
    "@VENV@/bin/python" main.py &
    disown
}

stop_shell() {
    pkill -f "$PROCESS" || return 1
    for _ in {1..50}; do
        running || return 0
        sleep 0.1
    done
    pkill -KILL -f "$PROCESS"
}

case "${1:-}" in
    ""|start)
        start_shell
        ;;
    stop)
        stop_shell || echo "vyrn-shell is not running"
        ;;
    restart)
        stop_shell
        start_shell
        ;;
    status)
        if pids=$(pgrep -f "$PROCESS"); then
            echo "vyrn-shell is running (pid ${pids//$'\n'/, })"
        else
            echo "vyrn-shell is not running"
            exit 1
        fi
        ;;
    -h|--help|help)
        cat <<'EOF'
Usage:
    vyrn-shell [start]          start the shell
    vyrn-shell stop             stop the shell
    vyrn-shell restart          restart the shell
    vyrn-shell status           show whether the shell is running
    vyrn-shell lock [-f]        lock the screen (-f: return once locked)
    vyrn-shell settings         open the settings window
    vyrn-shell game-mode [on|off|toggle]
                                  strip the eye candy for games (default: toggle)
    vyrn-shell setup <cmd>      install | sync | update | doctor | uninstall | logs
                                  (vyrn-shell setup --help for details)
    vyrn-shell -V, --version    show the installed version
    vyrn-shell -h, --help       show this message
EOF
        ;;
    -V|--version)
        version=$(sed -n 's/.*"version": *"\([^"]*\)".*/\1/p' version.json 2>/dev/null)
        name=$(sed -n 's/.*"name": *"\([^"]*\)".*/\1/p' version.json 2>/dev/null)
        commit=$(git rev-parse --short HEAD 2>/dev/null)
        echo "vyrn-shell ${version:-unknown}${name:+ $name}${commit:+ ($commit)}"
        ;;
    lock)
        # foreground + exec: xss-lock and swayidle -w watch this process,
        # and xss-lock's sleep fd must reach the locker
        shift
        exec "@VENV@/bin/python" -m lock "$@"
        ;;
    settings)
        exec "@VENV@/bin/python" -m settings
        ;;
    game-mode)
        case "${2:-toggle}" in
            on) call="set_enabled(True)" ;;
            off) call="set_enabled(False)" ;;
            toggle) call="toggle()" ;;
            *)
                echo "Usage: vyrn-shell game-mode [on|off|toggle]" >&2
                exit 2
                ;;
        esac
        # fabric-cli exits 0 even when the call raises, its output is the error
        out=$(fabric-cli exec vyrn "__import__('services.game_mode', fromlist=['_']).GameModeService().$call")
        [[ -z $out ]] || { echo "$out" >&2; exit 1; }
        ;;
    setup)
        shift
        export VYRN_PROG="vyrn-shell setup"
        export VYRN_DIR="@INSTALL_DIR@"
        py="@VENV@/bin/python"
        "$py" -c '' 2>/dev/null || py=python3
        exec "$py" installer/main.py "$@"
        ;;
    *)
        echo "vyrn-shell: unknown command '$1'" >&2
        match=$(python3 -c 'import difflib, sys; print(*difflib.get_close_matches(sys.argv[1], sys.argv[2:], 1))' "$1" "${COMMANDS[@]}" 2>/dev/null)
        [[ -z "$match" ]] || echo "Did you mean: vyrn-shell $match" >&2
        echo "See: vyrn-shell --help" >&2
        exit 2
        ;;
esac
