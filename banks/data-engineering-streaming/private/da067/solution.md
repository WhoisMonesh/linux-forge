```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-app.sh
#!/usr/bin/env bash
echo spark-submit --name app-job /opt/jobs/app.py
EOF
chmod +x /opt/data/spark/run-app.sh
```
