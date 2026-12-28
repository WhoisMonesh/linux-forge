```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-img.sh
#!/usr/bin/env bash
echo spark-submit --name img-job /opt/jobs/img.py
EOF
chmod +x /opt/data/spark/run-img.sh
```
