```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/job.rules
alert tcp any any -> any 8954 (msg:"Probe job"; sid:900055; rev:1;)
EOF
```
