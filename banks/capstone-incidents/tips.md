# Capstone SEV-1 Incident Response Tips

- Triage all layers first: config syntax, permissions, firewall rules, kernel params, and service status.
- Use **Inspect File → Diff vs Initial** to verify every change before running **Check All**.
- Always validate configs (`nginx -t`, `apachectl configtest`, `catalina.sh configtest`, `haproxy -c -f`, `terraform validate`, `ansible-playbook --syntax-check`).
