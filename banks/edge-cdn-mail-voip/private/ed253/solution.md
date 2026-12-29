```bash
grep -n 'old_relay_target' /etc/suricata/rules/app.rules
sed -i 's|old_relay_target|Probe app|g' /etc/suricata/rules/app.rules
cat /etc/suricata/rules/app.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/app.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
