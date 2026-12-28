```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/fw.rules
alert tcp any any -> any 8940 (msg:"Probe fw"; sid:900041; rev:1;)
EOF
```
