```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/flow.rules
alert tcp any any -> any 8938 (msg:"Probe flow"; sid:900039; rev:1;)
EOF
```
