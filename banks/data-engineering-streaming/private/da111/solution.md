```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-hr.sh
#!/usr/bin/env bash
echo spark-submit --name hr-job /opt/jobs/hr.py
EOF
chmod +x /opt/data/spark/run-hr.sh
```
