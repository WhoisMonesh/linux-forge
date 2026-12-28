```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-docs.sh
#!/usr/bin/env bash
echo spark-submit --name docs-job /opt/jobs/docs.py
EOF
chmod +x /opt/data/spark/run-docs.sh
```
