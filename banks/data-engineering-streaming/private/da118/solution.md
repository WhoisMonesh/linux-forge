```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-key.sh
#!/usr/bin/env bash
echo spark-submit --name key-job /opt/jobs/key.py
EOF
chmod +x /opt/data/spark/run-key.sh
```
