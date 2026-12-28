```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/crm.yaml
name: crm_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9324
EOF
```
