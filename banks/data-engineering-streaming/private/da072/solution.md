```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-batch.sh
#!/usr/bin/env bash
echo spark-submit --name batch-job /opt/jobs/batch.py
EOF
chmod +x /opt/data/spark/run-batch.sh
```
