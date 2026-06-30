# $1 width
# $2 height
# $3 min w
# $4 min h
# pretty simple shit...

__w=$1
__h=$2
__mw=$3
__mh=$4
__refreshRate=$5

TTS() {
    if [[ $__w -lt $__mw ]] || [[ $__h -lt $__mh ]]; then
        __pw=0
        __ph=0
        
        while [[ $__w -lt $__mw ]] || [[ $__h -lt $__mh ]]; do
            __pw=$__w
            __ph=$__h
            __w=$(tput cols)
            __h=$(tput lines)
            if [[ $__pw -ne $__w ]] || [[ $__ph -ne $__h ]]; then
                clear
                if [[ $__w -lt $__mw ]] && [[ $__h -lt $__mh ]]; then
                    echo "terminal width $__w is less than $3 and terminal height $__h is less than $4"
                elif [[ $__w -lt $__mw ]]; then
                    echo "terminal width $__w is less than $3"
                elif [[ $__h -lt $__mh ]]; then
                    echo "terminal height $__h is less than $4"
                fi
                sleep $__refreshRate
            fi

        done
    fi

}

TTS
