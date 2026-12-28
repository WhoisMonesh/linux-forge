```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-acct.sh
#!/usr/bin/env bash
echo spark-submit --name acct-job /opt/jobs/acct.py
EOF
chmod +x /opt/data/spark/run-acct.sh
```
