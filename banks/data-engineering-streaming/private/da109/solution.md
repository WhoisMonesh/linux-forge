```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-ha.sh
#!/usr/bin/env bash
echo spark-submit --name ha-job /opt/jobs/ha.py
EOF
chmod +x /opt/data/spark/run-ha.sh
```
