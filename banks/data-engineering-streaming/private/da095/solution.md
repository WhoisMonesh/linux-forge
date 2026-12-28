```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-evt.sh
#!/usr/bin/env bash
echo spark-submit --name evt-job /opt/jobs/evt.py
EOF
chmod +x /opt/data/spark/run-evt.sh
```
