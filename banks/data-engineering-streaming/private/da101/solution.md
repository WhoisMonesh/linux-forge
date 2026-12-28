```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-flow.sh
#!/usr/bin/env bash
echo spark-submit --name flow-job /opt/jobs/flow.py
EOF
chmod +x /opt/data/spark/run-flow.sh
```
