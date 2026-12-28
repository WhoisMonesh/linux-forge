```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-dns.sh
#!/usr/bin/env bash
echo spark-submit --name dns-job /opt/jobs/dns.py
EOF
chmod +x /opt/data/spark/run-dns.sh
```
