```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-idx.sh
#!/usr/bin/env bash
echo spark-submit --name idx-job /opt/jobs/idx.py
EOF
chmod +x /opt/data/spark/run-idx.sh
```
