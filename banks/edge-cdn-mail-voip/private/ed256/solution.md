```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/auto.rules
alert tcp any any -> any 8907 (msg:"Probe auto"; sid:900008; rev:1;)
EOF
```
