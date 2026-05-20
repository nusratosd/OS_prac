

f="contacts.txt"
[ -f "$f" ] || touch "$f"

add() {
    echo "Add Contact"
    read -p "Name: " n
    read -p "Phone: " p
    echo "$n:$p" >> "$f"
    echo "Added!"
}

search() {
    read -p "Search name: " s
    echo "Results:"
    grep -i "$s" "$f" || echo "Not found"
}

show() {
    echo "All Contacts:"
    [ -s "$f" ] && cat -n "$f" || echo "Empty"
}

while true; do
    echo ""
   -p "Choice: " c
    case $c in
        1) add ;;
        2) search ;;
        3) show ;;
        4) echo "Bye!"; exit ;;
        *) echo "Wrong choice!" ;;
    esac
    read -p "Press Enter..." _
done  echo "1. Add 2. Search 3. Show 4. Exit"
    read
