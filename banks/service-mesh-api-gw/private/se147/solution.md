```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/cms.yaml
name: cms_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9322
EOF
```
