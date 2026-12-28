```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-ing.sh
#!/usr/bin/env bash
echo spark-submit --name ing-job /opt/jobs/ing.py
EOF
chmod +x /opt/data/spark/run-ing.sh
```
