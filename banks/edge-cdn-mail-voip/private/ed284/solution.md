```bash
grep -n 'old_relay_target' /etc/suricata/rules/file.rules
sed -i 's|old_relay_target|Probe file|g' /etc/suricata/rules/file.rules
cat /etc/suricata/rules/file.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/file.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
