#!/bin/sh
PORT=${PORT:-8080}
UUID=${UUID:?UUID required}
WS_PATH=${WS_PATH:-/ws}
cat > /tmp/config.json <<EOF
{"log":{"loglevel":"warning"},"inbounds":[{"port":$PORT,"protocol":"vless","settings":{"clients":[{"id":"$UUID"}],"decryption":"none"},"streamSettings":{"network":"ws","wsSettings":{"path":"$WS_PATH"}}}],"outbounds":[{"protocol":"freedom"}]}
EOF
exec /usr/local/bin/xray run -config /tmp/config.json
