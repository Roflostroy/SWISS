#!/bin/bash
# ============================================================
#                   SWISS Multi-Tool Manager
# ============================================================

# ---------------------- WELCOME (shown once) ----------------------
show_welcome() {
    echo -e "\033[0;36m"
    cat <<'BANNER'
   ███████╗██╗    ██╗██╗███████╗███████╗
   ██╔════╝██║    ██║██║██╔════╝██╔════╝
   ███████╗██║ █╗ ██║██║███████╗███████╗
   ╚════██║██║███╗██║██║╚════██║╚════██║
   ███████║╚███╔███╔╝██║███████║███████║
   ╚══════╝ ╚══╝╚══╝ ╚═╝╚══════╝╚══════╝
BANNER
    echo -e "\033[0m"
}

# ---------------------- MAIN MENU ----------------------
main_menu() {
    show_welcome
    while true; do
        echo -e "\033[0;34m════════════════════════════════════════\033[0m"
        echo -e "          \033[1;37mSWISS — Main Menu\033[0m"
        echo -e "\033[0;34m════════════════════════════════════════\033[0m"
        echo -e "  \033[0;32m1\033[0m) Rights Manager  (manage permissions)"
        echo -e "  \033[0;32m2\033[0m) Hex Viewer      (view file in hex)"
        echo -e "  \033[0;32m3\033[0m) File Search     (search for files)"
        echo -e "  \033[0;31m0\033[0m) Exit"
        echo -e "\033[0;34m════════════════════════════════════════\033[0m"
        read -p "Select a program: " swiss_choice
        case "$swiss_choice" in
            1) rights_manager ;;
            2) hex_viewer ;;
            3) file_search ;;
            0) echo "Exiting SWISS."; exit 0 ;;
            *) echo "Invalid choice."; sleep 1 ;;
        esac
    done
}

# ============================================================
#                   1) RIGHTS MANAGER
# ============================================================
rights_manager() {
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'
while true;
    do
    cat <<'EOF'
     _                                _       _     _
    / \   ___ ___ ___  ___ ___   _ __(_) __ _| |__ | |_ ___
   / _ \ / __/ __/ _ \/ __/ __| | '__| |/ _` | '_ \| __/ __|
  / ___ \ (_| (_|  __/\__ \__ \ | |  | | (_| | | | | |_\__ \
 /_/   \_\___\___\___||___/___/ |_|  |_|\__, |_| |_|\__|___/
                                        |___/
EOF
       echo -e "${BLUE}════════════════════════════════════════${NC}"
    echo -e "$          Main Menu"
    echo -e "${BLUE}════════════════════════════════════════${NC}"
        echo -e "  ${GREEN}help${NC}    - permissions help"
    echo -e "  ${YELLOW}request${NC} - change file permissions"
    echo -e "  ${RED}exit${NC}    - exit"
    echo -e "${BLUE}════════════════════════════════════════${NC}"
    read message
    if [[ "$message" == "help" ]];
    then
    echo -e "############################################################################################################################################################################################"
    echo "Help:"
    echo -e "
     ${GREEN} 777 Full permissions (rwx)	Full permissions (rwx)	rwxrwxrwx	Absolute access for everyone. Any system user can read, modify, and delete this object. Extremely insecure for production servers.${NC}
    "
    echo -e "
    ${GREEN} 766	Read and write (rw-)	Read and write (rw-)	rwxr--w--w	Everyone can edit but not execute. The group and world can edit files, but only the owner can run a script or open a directory.${NC}
    "
    echo -e "
    ${GREEN} 755	Read and execute (r-x)	Read and execute (r-x)	rwxr-xr-x	Standard for websites and scripts. The owner modifies the code, while the web server (Nginx/Apache) and users can execute it.${NC}
    "
    echo -e "
    ${GREEN} 744	Read only (r--)	Read only (r--)	rwxr--r--	View without execution. The owner can run the script, while others can only view its source code.${NC}
    "
    echo -e "
   ${GREEN} 775	Full permissions (rwx)	Read and execute (r-x)	rwxrwxr-x	Team development. You and your colleagues from your group can fully code, while others can only run the product.${NC}
    "
    echo -e "
    ${GREEN} 770	Full permissions (rwx)	No access (---)	rwxrwx---	Private group project. Unauthorized users have no access to the file or directory at all.${NC}
    "
    echo -e "
    ${GREEN} 750	Read and execute (r-x)	No access (---)	rwxr-x---	Group control. Colleagues can use and read files, outsiders are completely isolated.${NC}
    "
    echo -e "
    ${GREEN} 700	No access (---)	No access (---)	rwx------	Maximum privacy. The file or directory is accessible only to you. Ideal for personal automation scripts.${NC}
    "
    echo "############################################################################################################################################################################################"
    fi
    if [[ "$message" == "request" ]];
    then
    echo -e "${GREEN} Enter the file name ( if it is in the same directory ) or its path ${NC}"
    read file
    echo -e "${GREEN} Enter the numeric permission code${NC}"
    read request
       if [[ -f "$file" ]];
    then
        chmod "$request" "$file"
        echo -e "${GREEN} Permissions $request for file $file have been set successfully!${NC}"
        ls -l "$file"
    elif [[ -d "$file" ]];
    then
        chmod -R "$request" "$file"
        echo -e "${GREEN} Permissions $request for directory $file and its contents have been set successfully!${NC}"
        ls -ld "$file"
        ls -l "$file"
    else
        echo -e "${RED} Error: '$file' not found (neither file nor directory).${NC}"
    fi
    fi
    if [[ "$message" == "exit" ]];
    then
    break
    fi
    done
}

# ============================================================
#                     2) HEX VIEWER
# ============================================================
hex_viewer() {
    echo -e '\
#     #  #######  #     #\n\
#     #  #         #   # \n\
#     #  #          # #  \n\
#######  #####       #   \n\
#     #  #          # #  \n\
#     #  #         #   # \n\
#     #  #######  #     #'
echo "Enter the file name";
read -r file;
if [ -e "$file" ]; #HEXVIEWER NAME
then
    encoding_now=$(file --mime-encoding -b "$file")

    if [ "$encoding_now" != "utf-8" ] && [ "$encoding_now" != "us-ascii" ]; then
        iconv -f "$encoding_now" -t "utf-8" "$file" -o "$file.tmp" 2>/dev/null
        target_file="$file.tmp"
    else
        target_file="$file"
    fi

    offset=0
    while IFS= read -r -d '' -n 16 chunk; 
    do
        [ -z "$chunk" ] && break
        echo -n "$chunk" > "$file.chunk"
        hex_str=$(xxd -p "$file.chunk" | tr -d '\n' | sed 's/../& /g')
        text_str=$(iconv -f "utf-8" -t "utf-8" "$file.chunk" 2>/dev/null | tr '\n\r' '..')
        
        printf "%08x: %-47s  |%s|\n" "$offset" "$hex_str" "$text_str"
        
        offset=$((offset + 16))
    done < "$target_file"

    rm -f "$file.tmp" "$file.chunk"
else
    echo "File not found"
fi
}

# ============================================================
#                     3) FILE SEARCH
# ============================================================
file_search() {
while true;
 do
echo "█████  ████ █████  ███  ████   ███  █   █ "
echo "█     █     █     █   █ █   █ █     █   █ "
echo "████   ███  ████  █████ ████  █     █████ "
echo "█         █ █     █   █ █  █  █     █   █ "
echo "█     ████  █████ █   █ █   █  ███  █   █ "
echo " "
echo "============================================================================="
    echo "Enter what you want to do"
    echo "Help"
    echo "Search"
    echo "Clear"
    echo "exit - return to the SWISS main menu"
    read choice
           if [[ "$choice" == "Help" ]]; then
        echo "============================================================================="
        echo "                              HELP"
        echo "============================================================================="
        echo "Available main menu commands:"
        echo ""
        echo "  Help    - show this help"
        echo "  Search  - go to the file search menu"
        echo "  Clear   - clear the screen"
        echo "  exit    - return to the SWISS main menu"
        echo ""
        echo "Search commands after entering Search:"
        echo ""
        echo "  file - search by name"
        echo "         Example: enter file, then name.txt"
        echo ""
        echo "  ext  - search by extension"
        echo "         Example: enter ext, then txt"
        echo ""
        echo "  time - search for files modified within the last N days"
        echo "         Example: enter time, then 7"
        echo ""
        echo "  size - search by size in find command format"
        echo "         Examples: +10M — larger than 10 MB"
        echo "                   -1G  — smaller than 1 GB"
        echo "                   1024c — exactly 1024 bytes"
        echo ""
        echo "  perm - search by access permissions in find format"
        echo "         Examples: 644, 755, -u+w"
        echo ""
        echo "Important:"
        echo "  - Commands Help, Search, Clear and exit are entered with the capitalization shown."
        echo "  - Search is performed across the entire file system /."
        echo "  - Access errors are hidden thanks to 2>/dev/null."
        echo "  - To stop the script, press Ctrl+C."
        echo "============================================================================="
    fi
    if  [[ "$choice" == "Search" ]];
    then
        echo "============================================================================"
        echo "Enter what you want to search for"
        echo "file - name"
        echo "ext - extension"
        echo "time - modification time (within how many days)"
        echo "size - Size"
        echo "perm - Access permissions"
        echo "empty - Searching for empty files"
        read file
        if [[ "$file" == "file" ]];
        then
        echo "Enter name"
        read name
        echo "Files: "
        find / -type f -iname "$name" 2>/dev/null
        echo "Directories: "
        find / -type d -iname "$name" 2>/dev/null
        echo "============================================================================"
        fi
        if [[ "$file" == "ext" ]];
        then
        echo "Enter extension"
        read ext
        find / -type f -iname "*.$ext" 2>/dev/null
        echo "============================================================================"
        fi
        if [[ "$file" == "time" ]];
        then
			echo "Enter which range you want to choose: "
			echo "day - in days, date - from a date, range - from one date to another"
  		    read time
        		if [[ "$time" == "day" ]];
        		then
        		echo "Enter time in days"
        		read time
        		echo "Files: "
        		find / -type f -mtime -$time 2>/dev/null
        		echo "Directories: "
        		find / -type d -mtime -$time 2>/dev/null
        		fi
        		if [[ "$time" == "date"   ]];
        		then
        		echo "Enter the date from which to start counting"
        		read time
        		 echo "Files modified after $time:"
                find / -type f -newermt "$time" 2>/dev/null
                echo "Directories modified after $time:"
                find / -type d -newermt "$time" 2>/dev/null
                fi
                if [[ "$time" == "range" ]];
                then
                echo "Enter start date"
                read start
                echo "Enter end date"
                read end
                echo "Files modified from $start to $end:"
                find / -type f -newermt "$start" ! -newermt "$end" 2>/dev/null
                echo "Directories modified from $start to $end:"
                find / -type d -newermt "$start" ! -newermt "$end" 2>/dev/null
                fi
        echo "============================================================================"
        fi
        if [[ "$file" == "size" ]];
        then
        echo "Enter size"
        read size
        echo "Files: "
        find / -type f -size "$size" 2>/dev/null
        echo "Directories: "
        find / -type  d -size "$size" 2>/dev/null
        echo "============================================================================"
        fi
        if [[ "$file" == "perm" ]];
        then
        echo "Enter permission code"
        read perm
        echo "Files: "
        find / -type f -perm "$perm" 2>/dev/null
        echo "Directories: "
        find / -type d -perm "$perm" 2>/dev/null
        echo "============================================================================"
        fi
        if [[ "$file" == "empty" ]];
        then
        echo "Files: "
        find / path -type f -empty 2>/dev/null
        echo "DIrectories: "
        find / path -type d -empty 2>/dev/null
        fi 	
    fi
    if [[ "$choice" == 'Clear' ]];
    then
    clear
    fi
    if [[ "$choice" == 'exit' ]];
    then
    break
    fi
done
}

# ============================================================
#                      LAUNCH
# ============================================================
main_menu
