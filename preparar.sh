#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
source_app=${1:-/Applications/Icnspack-Builder.app}
dest="$PWD/Icnspack-Builder ES.app"
resources=Contents/Resources
hash=$(shasum -a 256 "$source_app/$resources/Scripts/main.scpt" | awk '{print $1}')
[[ "$hash" == 633d04c78b037794a700318d792683a39912e8117c802b4b327fa67cd06e6d09 ]] || { echo "Versión de Icnspack-Builder incompatible con esta revisión."; exit 1; }
[[ ! -e "$dest" && ! -L "$dest" ]] || { echo "La copia ya existe. Usa una carpeta nueva."; exit 1; }
plutil -lint es.lproj/*.strings
tmp=$(mktemp -d "$PWD/.compilar.XXXXXXXX")
trap 'rm -rf -- "$tmp"' EXIT
osacompile -o "$tmp/main.scpt" main.applescript
ditto "$source_app" "$tmp/copia.app"
r="$tmp/copia.app/$resources"
textutil -convert rtf -font Helvetica -fontsize 13 -encoding UTF-8 -output "$r/description.rtfd/TXT.rtf" bienvenida.txt
sed -i '' 's/Build by /Creado por /g; s/Created from /Desarrollado con /g; s/Credit /Créditos: /g' "$r/Credits.html"
cp es.lproj/*.strings "$r/es.lproj/"
cp "$tmp/main.scpt" "$r/Scripts/main.scpt"
install -m 755 icnspack-Build "$r/Scripts/icnspack-Build"
plutil -replace CFBundleIdentifier -string org.kaoskinkae.IcnspackBuilderES "$r/../Info.plist"
plutil -replace CFBundleName -string 'Icnspack-Builder ES' "$r/../Info.plist"
mv "$tmp/copia.app" "$dest"
echo "Copia lista en $dest"
