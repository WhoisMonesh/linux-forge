```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/db.yaml
name: db_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9327
EOF
```
