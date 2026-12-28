```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-kiosk.sh
#!/usr/bin/env bash
echo spark-submit --name kiosk-job /opt/jobs/kiosk.py
EOF
chmod +x /opt/data/spark/run-kiosk.sh
```
