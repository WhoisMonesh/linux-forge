```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/adm.yaml
name: adm_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9301
EOF
```
