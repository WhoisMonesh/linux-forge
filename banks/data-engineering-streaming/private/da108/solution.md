```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-gw.sh
#!/usr/bin/env bash
echo spark-submit --name gw-job /opt/jobs/gw.py
EOF
chmod +x /opt/data/spark/run-gw.sh
```
