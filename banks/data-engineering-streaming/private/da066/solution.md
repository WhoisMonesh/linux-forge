```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-api.sh
#!/usr/bin/env bash
echo spark-submit --name api-job /opt/jobs/api.py
EOF
chmod +x /opt/data/spark/run-api.sh
```
