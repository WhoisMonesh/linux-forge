```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/file.rules
alert tcp any any -> any 8935 (msg:"Probe file"; sid:900036; rev:1;)
EOF
```
