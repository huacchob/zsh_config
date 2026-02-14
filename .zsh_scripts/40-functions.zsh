zam() {
    local dir="$1"
    if [[ -d "$dir" ]]; then
        zoxide add "$dir" && cd "$dir"
    else
        echo "Directory not found: $dir"
    fi
}

tmux-k() {
    tmux kill-session -t "$1"
}

tmux-n() {
    tmux new-session -A -s "$1"
}

tmux-a() {
    tmux attach -t "$1"
}

dshell() {
    docker exec -it "$1" bash
}

dckill() {
    local cname="$1"

    if [[ -z "$cname" ]]; then
        return 1
    fi

    docker stop "$cname"
    docker rm "$cname"
}
