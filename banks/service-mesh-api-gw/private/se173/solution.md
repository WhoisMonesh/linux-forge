```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/hr.yaml
name: hr_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9348
EOF
```
