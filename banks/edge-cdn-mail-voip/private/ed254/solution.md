```bash
grep -n 'old_relay_target' /etc/suricata/rules/arch.rules
sed -i 's|old_relay_target|Probe arch|g' /etc/suricata/rules/arch.rules
cat /etc/suricata/rules/arch.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/arch.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
