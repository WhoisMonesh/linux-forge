```bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/admin.yml
# elastic admin
network.host: 127.0.0.1
discovery.type: single-node
EOF
```
