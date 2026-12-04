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
if not type -q cat
echo "cat is not installed. Please install cat"
exit
end
if not type -q string
echo "string is not installed. Please install string"
exit
end
if not type -q sed
echo "sed is not installed. Please install sed"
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
echo "Type FAV-ADD to add a station to your favorites"
echo "Type FAV to see your saved favorite stations"
read -P "Search: " search
if test "$search" = "exit"
exit
end
if test -z "$search"
continue
end
if test "$search" = "FAV-ADD"
    set dir (dirname (status -f))
        if not test -f "$dir/favorites.txt"
            touch "$dir/favorites.txt"
        end
        read -P "Search for a station to add to favorites (enter nothing to go back): " searchfav
        if test -z "$searchfav"
            continue
        end
        set b (string escape --style=url -- $searchfav)
        set result (curl -s -A "F-Radio" "https://de1.api.radio-browser.info/json/stations/byname/$b?limit=40" | jq -r '.[] | [.name, .url_resolved] | @tsv')
        if test -z "$result"
            echo "No results found"
            read -P "Press enter to continue"
            continue
        end
        printf '%s\n' $result | nl
        read -P "Enter the number of the station to add to favorites (enter nothing to go back): " choice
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
        echo >> "$dir/favorites.txt" (printf '%s\n' $result | sed -n "$choice"p)
        echo "Station added to favorites"
        read -P "Press enter to continue"
        continue
end
if test "$search" = "FAV"
    set dir (dirname (status -f))
    if test -f "$dir/favorites.txt"
        set favs (cat "$dir/favorites.txt")
        printf '%s\n' (cat "$dir/favorites.txt") | nl
        read -P "Enter the number of the station to play (enter nothing to go back to search): " choicefav
        if test -z "$choicefav"
            continue
        end
        if not string match -qr '^[0-9]+$' "$choicefav"
            echo "Invalid choice"
            read -P "Press enter to continue"
            continue
        end
        if test "$choicefav" -gt (count $favs)
            echo "Invalid choice"
            read -P "Press enter to continue"
            continue
        end
        set fav555 (printf '%s\n' $favs | sed -n "$choicefav"p)
        set url (string split -f2 \t $fav555)
        echo "Playing $url"
        echo "Press q to stop the stream"
        mpv --no-video --quiet "$url"
    else
        echo "No favorite stations found"
    end
    read -P "Press enter to continue"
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
