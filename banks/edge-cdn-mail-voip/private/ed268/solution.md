```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/chat.rules
alert tcp any any -> any 8919 (msg:"Probe chat"; sid:900020; rev:1;)
EOF
```
