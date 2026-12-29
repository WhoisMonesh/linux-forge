```bash
grep -n 'old_relay_target' /etc/suricata/rules/fed.rules
sed -i 's|old_relay_target|Probe fed|g' /etc/suricata/rules/fed.rules
cat /etc/suricata/rules/fed.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/fed.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
