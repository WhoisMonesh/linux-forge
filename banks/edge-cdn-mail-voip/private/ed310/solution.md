```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/meta.rules
alert tcp any any -> any 8961 (msg:"Probe meta"; sid:900062; rev:1;)
EOF
```
