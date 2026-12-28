```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-bus.sh
#!/usr/bin/env bash
echo spark-submit --name bus-job /opt/jobs/bus.py
EOF
chmod +x /opt/data/spark/run-bus.sh
```
