```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/dns.yaml
name: dns_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9328
EOF
```
