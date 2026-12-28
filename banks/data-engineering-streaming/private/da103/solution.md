```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-fw.sh
#!/usr/bin/env bash
echo spark-submit --name fw-job /opt/jobs/fw.py
EOF
chmod +x /opt/data/spark/run-fw.sh
```
