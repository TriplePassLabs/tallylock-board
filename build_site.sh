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
fonts = ('<style>@font-face{font-family:"Schibsted Grotesk";src:url(/assets/schib.woff2) format("woff2");font-weight:400 900;font-display:swap}</style>\n'
         '<link rel="icon" href="/favicon.svg" type="image/svg+xml">\n'
         '<link rel="canonical" href="https://triplepasslabs.com/tallylock/board/">\n'
         '<meta name="theme-color" content="#000000">\n'
         '<meta name="description" content="TallyLock Receipts Board: AI eval results with every run counted, re-checked from their records.">\n')
link = 'style="color:inherit;margin-right:12px;padding:12px 0;display:inline-block"'
nav = ('<p style="margin:0 0 34px;font-weight:600;font-size:0.95rem"><a href="/" style="color:inherit;font-weight:900;text-decoration:none;margin-right:14px;padding:12px 0;display:inline-block">'
       'TRIPLE<span style="color:var(--accent)">::</span>PASS</a>'
       f'<a href="/tallylock/" {link}>TallyLock</a><a href="https://github.com/TriplePassLabs/tallylock-board" {link}>How to submit</a></p>\n')
assert html.count("</head>") == 1 and html.count("<main>\n") == 1
page.write_text(html.replace("</head>", fonts + "</head>").replace("<main>\n", "<main>\n" + nav))
PY
