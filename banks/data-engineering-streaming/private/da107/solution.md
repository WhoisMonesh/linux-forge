```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-grpc.sh
#!/usr/bin/env bash
echo spark-submit --name grpc-job /opt/jobs/grpc.py
EOF
chmod +x /opt/data/spark/run-grpc.sh
```
