```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/cart.yaml
name: cart_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9316
EOF
```
