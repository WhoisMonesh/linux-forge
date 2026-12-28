```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-crm.sh
#!/usr/bin/env bash
echo spark-submit --name crm-job /opt/jobs/crm.py
EOF
chmod +x /opt/data/spark/run-crm.sh
```
