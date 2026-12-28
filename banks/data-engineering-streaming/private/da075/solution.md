```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-boot.sh
#!/usr/bin/env bash
echo spark-submit --name boot-job /opt/jobs/boot.py
EOF
chmod +x /opt/data/spark/run-boot.sh
```
