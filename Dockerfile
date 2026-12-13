FROM alpine:3.20
RUN apk add --no-cache curl unzip ca-certificates bash \
 && curl -sL -o /tmp/mihomo.gz https://github.com/MetaCubeX/mihomo/releases/download/v1.19.35/mihomo-linux-amd64-v1.19.35.gz \
 && gunzip /tmp/mihomo.gz && mv /tmp/mihomo /usr/local/bin/mihomo && chmod +x /usr/local/bin/mihomo \
 && curl -sL -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/download/v25.1.30/Xray-linux-64.zip \
 && unzip -o /tmp/xray.zip xray -d /usr/local/bin && chmod +x /usr/local/bin/xray \
 && rm -f /tmp/xray.zip
COPY mihomo.yaml /etc/mihomo.yaml
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
CMD ["/entrypoint.sh"]
