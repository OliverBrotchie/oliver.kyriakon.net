#!/bin/sh
set -eu
cd "$(dirname "$0")"
pandoc cv.md --from=markdown+hard_line_breaks+autolink_bare_uris-smart --to=html5 --wrap=none --standalone --css=cv.css --lua-filter=break.lua --output=cv.html
browser=${BROWSER:-/Applications/Chromium.app/Contents/MacOS/Chromium}
profile=$(mktemp -d)
trap 'rm -rf "$profile"' EXIT HUP INT TERM
"$browser" --headless --disable-gpu --no-pdf-header-footer --user-data-dir="$profile" --print-to-pdf="$PWD/cv.pdf" "file://$PWD/cv.html"
# Chromium stamps the build time into the PDF; fix it so rebuilds are byte-stable.
perl -pi -e "s#/(CreationDate|ModDate) \(D:[^)]*\)#/\$1 (D:20000101000000+00'00')#g" cv.pdf
