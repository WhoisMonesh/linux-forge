```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-cms.sh
#!/usr/bin/env bash
echo spark-submit --name cms-job /opt/jobs/cms.py
EOF
chmod +x /opt/data/spark/run-cms.sh
```
