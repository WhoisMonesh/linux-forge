```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/ing.yaml
name: ing_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9352
EOF
```
