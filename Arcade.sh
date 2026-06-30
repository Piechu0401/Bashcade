MainMenu() {
    clear
    __optionState=0
    __refreshRate=0.1
    __size=0
    __minWidth=80
    __minHeight=40
    __ttsp="./TerminalTooSmall.sh"
    declare -A __menu
    
    IFS=''
    while read -r __line; do
        __menu[$__size]=$__line
        ((++__size))
    done < menu.txt

    while [[ true ]]; do
        clear
        __r=$(tput lines)
        __c=$(tput cols)

        if [[ $__r -lt $__minHeight ]] || [[ $__c -lt $__minWidth ]]; then
            $__ttsp $__c $__r $__mw $__mh
        fi

        for (( __i=0;__i<__size;++__i )); do
            echo ${__menu[$__i]}
        done
        
        sleep $__refreshRate
    done

    clear

}

MainMenu
