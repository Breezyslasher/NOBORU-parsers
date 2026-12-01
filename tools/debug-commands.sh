# Temporary: commands run by the Debug parsers workflow; output lands in debug/commands.txt.
T=https://data.tnlycdn.com/chapters/manga_5ed6bebe7e8e3/89192a5ca101fdc75e4397714c5961d0/001.jpg
W=https://nocfsb.com/wp-content/uploads/2023/06/0-1086x1536.webp
probe() { printf '%-60s ' "$1"; shift; curl -s -o /dev/null -r 0-63 -m 30 -w '%{http_code} %{content_type}\n' "$@"; }
CHROME="Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/58.0.3029.110 Safari/537.36"
VITA="Mozilla/5.0 (PlayStation Vita 3.74) AppleWebKit/536.26 (KHTML, like Gecko) Silk/3.2"
probe "toonily chrome ua" -A "$CHROME" -H "Referer: https://toonily.com/" "$T"
probe "toonily vita ua" -A "$VITA" -H "Referer: https://toonily.com/" "$T"
probe "toonily curl ua" -H "Referer: https://toonily.com/" "$T"
probe "toonily chrome ua + accept jpeg" -A "$CHROME" -H "Accept: image/jpeg,image/png,*/*;q=0.1" -H "Referer: https://toonily.com/" "$T"
probe "toonily chrome ua + accept jpeg only" -A "$CHROME" -H "Accept: image/jpeg" -H "Referer: https://toonily.com/" "$T"
probe "wsrv toonily" -A "$CHROME" "https://wsrv.nl/?url=$T&output=jpg"
probe "wsrv nocfsb webp" -A "$CHROME" "https://wsrv.nl/?url=$W&output=jpg"
probe "nocfsb .webp -> .jpg" -A "$CHROME" "${W%.webp}.jpg"
