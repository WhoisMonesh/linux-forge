```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-auto.sh
#!/usr/bin/env bash
echo spark-submit --name auto-job /opt/jobs/auto.py
EOF
chmod +x /opt/data/spark/run-auto.sh
```
