```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/arch.yaml
name: arch_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9305
EOF
```
