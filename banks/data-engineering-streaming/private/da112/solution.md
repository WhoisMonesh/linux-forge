```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-iam.sh
#!/usr/bin/env bash
echo spark-submit --name iam-job /opt/jobs/iam.py
EOF
chmod +x /opt/data/spark/run-iam.sh
```
