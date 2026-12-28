```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/mesh.rules
alert tcp any any -> any 8960 (msg:"Probe mesh"; sid:900061; rev:1;)
EOF
```
