#!/usr/bin/env bash
# Build the Receipts Board for triplepasslabs.com/tallylock/board/: the plain `tallylock board` page plus the site's
# fonts and a link back to the product page. Usage: build_site.sh OUT_DIR
set -euo pipefail
cd "$(dirname "$0")"
out=${1:?output directory}
tallylock registry verify registry --json > /dev/null
tallylock board registry --out "$out" --json > /dev/null
python3 - "$out/index.html" <<'PY'
import sys
from pathlib import Path
page = Path(sys.argv[1]); html = page.read_text()
fonts = ('<link rel="preconnect" href="https://fonts.googleapis.com">\n<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>\n'
         '<link href="https://fonts.googleapis.com/css2?family=Schibsted+Grotesk:wght@400;600;700;800&family=JetBrains+Mono:wght@500&display=swap" rel="stylesheet">\n'
         '<link rel="canonical" href="https://triplepasslabs.com/tallylock/board/">\n'
         '<meta name="description" content="TallyLock Receipts Board: AI eval results with every run counted, re-checked from their records.">\n')
nav = ('<p style="margin:0 0 28px;font-size:0.9rem"><a href="/" style="color:inherit;font-weight:800;text-decoration:none">TRIPLE::PASS LABS</a>'
       ' &nbsp;/&nbsp; <a href="/tallylock/">TallyLock</a> &nbsp;/&nbsp; <a href="https://github.com/TriplePassLabs/tallylock-board">Registry and how to submit</a></p>\n')
assert html.count("</head>") == 1 and html.count("<main>\n") == 1
page.write_text(html.replace("</head>", fonts + "</head>").replace("<main>\n", "<main>\n" + nav))
PY
