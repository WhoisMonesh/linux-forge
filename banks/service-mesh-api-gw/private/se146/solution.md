```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/cli.yaml
name: cli_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9321
EOF
```
