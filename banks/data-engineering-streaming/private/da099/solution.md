```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-fin.sh
#!/usr/bin/env bash
echo spark-submit --name fin-job /opt/jobs/fin.py
EOF
chmod +x /opt/data/spark/run-fin.sh
```
