```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-cron.sh
#!/usr/bin/env bash
echo spark-submit --name cron-job /opt/jobs/cron.py
EOF
chmod +x /opt/data/spark/run-cron.sh
```
