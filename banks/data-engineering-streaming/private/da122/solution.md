```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-map.sh
#!/usr/bin/env bash
echo spark-submit --name map-job /opt/jobs/map.py
EOF
chmod +x /opt/data/spark/run-map.sh
```
