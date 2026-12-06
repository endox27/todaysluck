#!/bin/sh
# Run before committing a site change so browsers holding an old copy reload the new one.
cd "$(dirname "$0")/.." || exit 1
b=$(date +%Y%m%d%H%M%S)
sed -i "s#<meta name=\"build\" content=\"[0-9]*\">#<meta name=\"build\" content=\"$b\">#" index.html
sed -i "s#i18n.js?v=[0-9a-z]*\"#i18n.js?v=$b\"#" index.html
echo "build $b"
