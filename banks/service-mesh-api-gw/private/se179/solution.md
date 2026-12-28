```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/job.yaml
name: job_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9354
EOF
```
