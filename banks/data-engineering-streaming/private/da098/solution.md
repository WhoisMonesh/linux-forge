```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-file.sh
#!/usr/bin/env bash
echo spark-submit --name file-job /opt/jobs/file.py
EOF
chmod +x /opt/data/spark/run-file.sh
```
