```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/cert.yaml
name: cert_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9318
EOF
```
