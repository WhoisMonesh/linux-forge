```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-form.sh
#!/usr/bin/env bash
echo spark-submit --name form-job /opt/jobs/form.py
EOF
chmod +x /opt/data/spark/run-form.sh
```
