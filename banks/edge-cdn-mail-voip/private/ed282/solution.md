```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/exp.rules
alert tcp any any -> any 8933 (msg:"Probe exp"; sid:900034; rev:1;)
EOF
```
