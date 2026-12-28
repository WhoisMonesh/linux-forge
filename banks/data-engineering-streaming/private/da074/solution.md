```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-blob.sh
#!/usr/bin/env bash
echo spark-submit --name blob-job /opt/jobs/blob.py
EOF
chmod +x /opt/data/spark/run-blob.sh
```
