```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/alert.yaml
name: alert_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9302
EOF
```
