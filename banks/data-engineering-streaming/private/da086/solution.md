```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-core.sh
#!/usr/bin/env bash
echo spark-submit --name core-job /opt/jobs/core.py
EOF
chmod +x /opt/data/spark/run-core.sh
```
