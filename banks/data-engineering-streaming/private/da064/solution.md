```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-adm.sh
#!/usr/bin/env bash
echo spark-submit --name adm-job /opt/jobs/adm.py
EOF
chmod +x /opt/data/spark/run-adm.sh
```
