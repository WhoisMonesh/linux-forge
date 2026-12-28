```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/gql.yaml
name: gql_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9343
EOF
```
