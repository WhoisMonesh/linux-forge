```bash
grep -n 'old_relay_target' /etc/suricata/rules/crm.rules
sed -i 's|old_relay_target|Probe crm|g' /etc/suricata/rules/crm.rules
cat /etc/suricata/rules/crm.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/crm.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
