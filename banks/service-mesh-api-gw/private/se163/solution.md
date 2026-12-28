```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/flow.yaml
name: flow_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9338
EOF
```
