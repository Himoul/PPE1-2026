FICHIER=$1

if [ $# -ne 1 ]
then
	echo "Le script attend un fichier d'URL en argument"
	exit 1
fi
echo -e "<table>\n"
echo -e "<tr><th>Code HTTP</th><th>URL</th><th>Encodage</th><th>Nombre de mots</th></tr>"

while read -r line;
do
        data=$(curl -L -i -w "%{http_code}\n%{content_type}" -o ./.data.tmp -s ${line})
	http_code=$(echo "$data" | head -1)
	encoding=$(echo "$data" | tail -1 | grep -P -o "charset=\S+" | cut -d"=" -f2)
	wc=$(cat ./.data.tmp | lynx -dump -nolist -stdin | wc -w)
	echo -e "<tr><td>$http_code</td><td>${line}</td><td>$encoding</td><td>$wc</td></tr>"
done < "$FICHIER"

echo "</table>"
