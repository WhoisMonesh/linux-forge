```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-hook.sh
#!/usr/bin/env bash
echo spark-submit --name hook-job /opt/jobs/hook.py
EOF
chmod +x /opt/data/spark/run-hook.sh
```
