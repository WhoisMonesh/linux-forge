```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-job.sh
#!/usr/bin/env bash
echo spark-submit --name job-job /opt/jobs/job.py
EOF
chmod +x /opt/data/spark/run-job.sh
```
