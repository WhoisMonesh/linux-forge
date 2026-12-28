```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/acct.yaml
name: acct_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9300
EOF
```
