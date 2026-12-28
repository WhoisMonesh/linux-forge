```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-auth.sh
#!/usr/bin/env bash
echo spark-submit --name auth-job /opt/jobs/auth.py
EOF
chmod +x /opt/data/spark/run-auth.sh
```
