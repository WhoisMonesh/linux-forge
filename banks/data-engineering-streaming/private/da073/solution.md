```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-bill.sh
#!/usr/bin/env bash
echo spark-submit --name bill-job /opt/jobs/bill.py
EOF
chmod +x /opt/data/spark/run-bill.sh
```
