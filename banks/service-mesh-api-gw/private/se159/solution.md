```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/fed.yaml
name: fed_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9334
EOF
```
