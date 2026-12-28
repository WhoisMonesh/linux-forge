```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/key.rules
alert tcp any any -> any 8955 (msg:"Probe key"; sid:900056; rev:1;)
EOF
```
