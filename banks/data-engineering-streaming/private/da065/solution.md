```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-alert.sh
#!/usr/bin/env bash
echo spark-submit --name alert-job /opt/jobs/alert.py
EOF
chmod +x /opt/data/spark/run-alert.sh
```
