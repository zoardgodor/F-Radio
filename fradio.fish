#!/usr/bin/env fish

if not type -q curl
echo "curl is not installed. Please install curl"
exit
end

if not type -q mpv
echo "mpv is not installed. Please install mpv"
exit
end
if not type -q jq
echo "jq is not installed. Please install jq"
exit
end

# function asd
# sleep 5
# clear
# echo "Press q to stop the stream"
# end

while true
clear
echo "F-Radio"
echo "------"
echo "Search for a radio station by name"
echo "Type exit to quit"
read -P "Search: " search
if test "$search" = "exit"
exit
end
if test -z "$search"
continue
end
set a (string escape --style=url -- $search)
    set result (curl -s -A "F-Radio" "https://de1.api.radio-browser.info/json/stations/byname/$a?limit=40" | jq -r '.[] | [.name, .url_resolved] | @tsv')
if test -z "$result"
echo "No results found"
read -P "Press enter to continue"
continue
end
printf '%s\n' $result | nl
read -P "Enter the number of the station to play (enter nothing to search again): " choice
if test -z "$choice"
continue
end
if not string match -qr '^[0-9]+$' "$choice"
echo "Invalid choice"
read -P "Press enter to continue"
continue
end
if test "$choice" -gt (count $result)
echo "Invalid choice"
read -P "Press enter to continue"
continue
end
set url (printf '%s\n' $result | sed -n "$choice"p)
set url2 (string split -f2 \t $url)
echo "Playing $url2"
echo "Press q to stop the stream"
mpv --no-video --quiet "$url2"
end
