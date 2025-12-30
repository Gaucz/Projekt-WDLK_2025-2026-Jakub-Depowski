#!/usr/bin/env bash
if [[ $# -ne 1 ]]; then
echo "Musisz podac dokladnie jeden katalog jako argument"
exit 1
fi
path="$1"

if [[ ! -d "$path" ]]; then
echo "Blad :'$path' nie jest katalogiem"
exit 1
fi
declare -A checksum_dict

 for file in "$path"/*; do
	 [[ -f "$file" ]] || continue
	 checksum=$(sha256sum "$file" | cut -d ' ' -f1)

	 if [[ -n "${checksum_dict[$checksum]}" ]]; then
	 echo: "Znaleziono duplikat!"
	 echo "Oryginal: ${checksum_dict[$checksum]}"
	 echo "Duplikat: $file"

	 read -p "Czy chcesz usunac duplikat $file? (t/n):" choice
	 if [[ "choice"=="t" ]]; then
	 rm "$file"
	 echo "Plik $file zostal usuniety"
	 else
	 echo "pominieto usuwanie"
	 fi
 	else
	 checksum_dict[$checksum]="$file"
	 fi

 done
