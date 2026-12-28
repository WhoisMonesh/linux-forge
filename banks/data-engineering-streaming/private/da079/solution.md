```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-cart.sh
#!/usr/bin/env bash
echo spark-submit --name cart-job /opt/jobs/cart.py
EOF
chmod +x /opt/data/spark/run-cart.sh
```
