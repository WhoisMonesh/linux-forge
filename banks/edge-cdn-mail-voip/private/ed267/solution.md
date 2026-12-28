```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/cert.rules
alert tcp any any -> any 8918 (msg:"Probe cert"; sid:900019; rev:1;)
EOF
```
