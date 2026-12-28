```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/job.yaml
id: job-up
type: roundrobin
nodes:
  "127.0.0.1:8754": 1
EOF
```
