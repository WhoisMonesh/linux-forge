```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/cron.yaml
name: cron_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9325
EOF
```
