```bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/chat.yml
# elastic chat
network.host: 127.0.0.1
discovery.type: single-node
EOF
```
