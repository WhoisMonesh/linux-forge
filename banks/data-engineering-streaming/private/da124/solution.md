```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-meta.sh
#!/usr/bin/env bash
echo spark-submit --name meta-job /opt/jobs/meta.py
EOF
chmod +x /opt/data/spark/run-meta.sh
```
