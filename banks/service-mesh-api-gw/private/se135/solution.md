```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/bill.yaml
name: bill_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9310
EOF
```
