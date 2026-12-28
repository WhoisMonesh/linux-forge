```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-bak.sh
#!/usr/bin/env bash
echo spark-submit --name bak-job /opt/jobs/bak.py
EOF
chmod +x /opt/data/spark/run-bak.sh
```
