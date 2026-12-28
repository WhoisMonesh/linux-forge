```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-flag.sh
#!/usr/bin/env bash
echo spark-submit --name flag-job /opt/jobs/flag.py
EOF
chmod +x /opt/data/spark/run-flag.sh
```
