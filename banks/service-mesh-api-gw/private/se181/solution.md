```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/kiosk.yaml
name: kiosk_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9356
EOF
```
