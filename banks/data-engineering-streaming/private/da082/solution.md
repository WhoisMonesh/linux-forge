```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-chat.sh
#!/usr/bin/env bash
echo spark-submit --name chat-job /opt/jobs/chat.py
EOF
chmod +x /opt/data/spark/run-chat.sh
```
