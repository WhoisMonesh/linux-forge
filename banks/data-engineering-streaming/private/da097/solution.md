```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-fed.sh
#!/usr/bin/env bash
echo spark-submit --name fed-job /opt/jobs/fed.py
EOF
chmod +x /opt/data/spark/run-fed.sh
```
