```bash
grep -n 'old_relay_target' /etc/suricata/rules/mesh.rules
sed -i 's|old_relay_target|Probe mesh|g' /etc/suricata/rules/mesh.rules
cat /etc/suricata/rules/mesh.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/mesh.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
