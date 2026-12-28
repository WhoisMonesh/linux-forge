```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-inv.sh
#!/usr/bin/env bash
echo spark-submit --name inv-job /opt/jobs/inv.py
EOF
chmod +x /opt/data/spark/run-inv.sh
```
