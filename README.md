# F-Radio
An online radio listener written in fish. Using radio-browser API and mpv

## You need to install these packages:
Debian:
```bash
sudo apt install fish curl mpv jq cat sed binutils coreutils
```

Fedora:
```bash
sudo dnf install fish curl mpv jq cat sed binutils coreutils
```

## Usage

Make it executable:
```bash
chmod +x fradio.fish
```

Execute:
```bash
./fradio.fish
```

After starting, you will see a search menu

You need to enter the name of a radio station here.

If you type "exit" here, the script will exit.


40 or less online radio streams will load based on your search. They will be numbered. You need to enter the number of a radio stream, and the script will play it. If you press enter without entering anything, it will return to the search.

If after making a selection, it doesn't start playing, instead returns immediately to the search screen, try again. If it still doesn't work, that particular stream might not be playable.

## Favorites (Saved Radios)
Enter FAV-ADD in the search field. This will create a favorites.txt file in the same location as fradio.fish. Then you have to search for a radio. You need to enter the number of a radio stream, and it will be added to your favorites.

If you enter FAV in the main search field, it will list the saved radio streams, and you can play one of them if you enter its number.

You can delete a saved radio by opening the favorites.txt file and deleting a radio manually.

## About
The script is written by Zoárd Gódor
Radio stream searching works via the Radio-Browser API.