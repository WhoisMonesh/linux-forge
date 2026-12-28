```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/blob.rules
alert tcp any any -> any 8911 (msg:"Probe blob"; sid:900012; rev:1;)
EOF
```
