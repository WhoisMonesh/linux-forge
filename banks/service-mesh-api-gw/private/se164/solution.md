```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/form.yaml
name: form_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9339
EOF
```
