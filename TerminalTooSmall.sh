# $1 width
# $2 height
# $3 min w
# $4 min h
# pretty simple shit...

TTS() {
    clear
    if [[ $1 -lt $3 ]] || [[ $2 -lt $4 ]]; then
        __w=$1
        __h=$2
        
        while [[ $__w -lt $3 ]] || [[ $__h -lt $4 ]]; do
            __w=$(tput cols)
            __h=$(tput lines)

            if [[ $__w -lt $3 ]] && [[ $__h -lt $4 ]]; then
                echo "terminal width $__w is less than $3 and terminal height $__h is less than $4"
            elif [[ $__w -lt $3 ]]; then
                echo "terminal width $__w is less than $3"
            elif [[ $__h -lt $4 ]]; then
                echo "terminal height $__h is less than $4"
            fi

        done
    fi

}

TTS
