```bash
grep -n 'old_relay_target' /etc/suricata/rules/cache.rules
sed -i 's|old_relay_target|Probe cache|g' /etc/suricata/rules/cache.rules
cat /etc/suricata/rules/cache.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/cache.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
