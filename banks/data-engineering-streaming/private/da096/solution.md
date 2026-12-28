```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-exp.sh
#!/usr/bin/env bash
echo spark-submit --name exp-job /opt/jobs/exp.py
EOF
chmod +x /opt/data/spark/run-exp.sh
```
