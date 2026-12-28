```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-db.sh
#!/usr/bin/env bash
echo spark-submit --name db-job /opt/jobs/db.py
EOF
chmod +x /opt/data/spark/run-db.sh
```
