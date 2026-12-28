```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-cache.sh
#!/usr/bin/env bash
echo spark-submit --name cache-job /opt/jobs/cache.py
EOF
chmod +x /opt/data/spark/run-cache.sh
```
