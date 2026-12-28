```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/calc.yaml
name: calc_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9315
EOF
```
