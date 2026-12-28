```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-edge.sh
#!/usr/bin/env bash
echo spark-submit --name edge-job /opt/jobs/edge.py
EOF
chmod +x /opt/data/spark/run-edge.sh
```
