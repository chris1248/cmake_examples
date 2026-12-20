

function occupy_time() {
    local duration=$1
    local start_time=$(date +%s)
    local end_time=$((start_time + duration))
    while [ $(date +%s) -lt $end_time ]; do
        echo "Occupying time... $((end_time - $(date +%s))) seconds remaining"
        sleep 1
    done
}


main() {
    ACTION=$1
    case $ACTION in
        occupy)
            occupy_time "$2"
            ;;
        *)
            echo "Unknown action: $ACTION"
            ;;
    esac
}

main "$@"