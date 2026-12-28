```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-cdn.sh
#!/usr/bin/env bash
echo spark-submit --name cdn-job /opt/jobs/cdn.py
EOF
chmod +x /opt/data/spark/run-cdn.sh
```
