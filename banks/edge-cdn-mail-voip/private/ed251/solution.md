```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/alert.rules
alert tcp any any -> any 8902 (msg:"Probe alert"; sid:900003; rev:1;)
EOF
```
