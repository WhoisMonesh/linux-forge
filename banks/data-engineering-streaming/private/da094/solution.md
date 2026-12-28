```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-etl.sh
#!/usr/bin/env bash
echo spark-submit --name etl-job /opt/jobs/etl.py
EOF
chmod +x /opt/data/spark/run-etl.sh
```
