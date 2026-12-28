```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/mail.yaml
name: mail_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9358
EOF
```
