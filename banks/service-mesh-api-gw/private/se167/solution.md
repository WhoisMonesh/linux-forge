```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/git.yaml
name: git_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9342
EOF
```
