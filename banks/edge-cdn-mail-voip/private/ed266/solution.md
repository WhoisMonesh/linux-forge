```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/cdn.rules
alert tcp any any -> any 8917 (msg:"Probe cdn"; sid:900018; rev:1;)
EOF
```
