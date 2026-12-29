```bash
grep -n 'old_relay_target' /etc/suricata/rules/ing.rules
sed -i 's|old_relay_target|Probe ing|g' /etc/suricata/rules/ing.rules
cat /etc/suricata/rules/ing.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/ing.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
