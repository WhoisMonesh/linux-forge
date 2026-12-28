```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/cart.json
{"name":"cdc-cart","config":{"topic.prefix":"cart","table.include.list":"public.cart"}}
EOF
```
