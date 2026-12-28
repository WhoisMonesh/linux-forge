```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/ci.yaml
name: ci_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9320
EOF
```
