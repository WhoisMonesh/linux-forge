```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-log.sh
#!/usr/bin/env bash
echo spark-submit --name log-job /opt/jobs/log.py
EOF
chmod +x /opt/data/spark/run-log.sh
```
