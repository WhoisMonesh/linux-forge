```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/exp.yaml
name: exp_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9333
EOF
```
