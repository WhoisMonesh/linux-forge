```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/calc.rules
alert tcp any any -> any 8915 (msg:"Probe calc"; sid:900016; rev:1;)
EOF
```
