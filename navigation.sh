marco() {
    pwd > ~/.marco_location
    echo "Saved current directory"
}

polo() {
    if [[ -f ~/.marco_location ]]; then
        local target
        target=$(cat ~/.marco_location)
        cd "$target"
    else
        echo "Error: No location saved. Run 'marco' first."
    fi
}



