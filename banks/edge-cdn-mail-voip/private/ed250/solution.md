```bash
grep -n 'old_relay_target' /etc/suricata/rules/adm.rules
sed -i 's|old_relay_target|Probe adm|g' /etc/suricata/rules/adm.rules
cat /etc/suricata/rules/adm.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/adm.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
