```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/evt.yaml
name: evt_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9332
EOF
```
