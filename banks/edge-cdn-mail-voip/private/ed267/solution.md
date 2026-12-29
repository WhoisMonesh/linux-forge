```bash
grep -n 'old_relay_target' /etc/suricata/rules/cert.rules
sed -i 's|old_relay_target|Probe cert|g' /etc/suricata/rules/cert.rules
cat /etc/suricata/rules/cert.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/cert.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
