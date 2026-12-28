```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/blob.yaml
id: blob-up
type: roundrobin
nodes:
  "127.0.0.1:8711": 1
EOF
```
