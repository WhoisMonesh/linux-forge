```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-data.sh
#!/usr/bin/env bash
echo spark-submit --name data-job /opt/jobs/data.py
EOF
chmod +x /opt/data/spark/run-data.sh
```
