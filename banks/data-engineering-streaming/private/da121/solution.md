```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-mail.sh
#!/usr/bin/env bash
echo spark-submit --name mail-job /opt/jobs/mail.py
EOF
chmod +x /opt/data/spark/run-mail.sh
```
