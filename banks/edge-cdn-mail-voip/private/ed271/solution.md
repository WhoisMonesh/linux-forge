```bash
grep -n 'old_relay_target' /etc/suricata/rules/cms.rules
sed -i 's|old_relay_target|Probe cms|g' /etc/suricata/rules/cms.rules
cat /etc/suricata/rules/cms.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/cms.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
