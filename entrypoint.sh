#!/bin/bash
# Phone -> VLESS+WS (xray, $PORT) -> socks5 127.0.0.1:7890 (mihomo) -> OpenVPN KR/JP residential
set -e
PORT="${PORT:-8080}"
UUID="${CLIENT_ID:?set CLIENT_ID env to a uuid}"
WS_PATH="${WS_PATH:-/ws}"
cat > /etc/xray.json <<EOF
{"log":{"loglevel":"warning"},
 "inbounds":[{"port":${PORT},"protocol":"vless","settings":{"clients":[{"id":"${UUID}"}],"decryption":"none"},
   "streamSettings":{"network":"ws","wsSettings":{"path":"${WS_PATH}"}}}],
 "outbounds":[{"protocol":"socks","settings":{"servers":[{"address":"127.0.0.1","port":7890}]}}]}
EOF
mihomo -f /etc/mihomo.yaml &
exec xray run -c /etc/xray.json
