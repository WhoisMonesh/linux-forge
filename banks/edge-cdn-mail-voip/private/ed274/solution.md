```bash
grep -n 'old_relay_target' /etc/suricata/rules/cron.rules
sed -i 's|old_relay_target|Probe cron|g' /etc/suricata/rules/cron.rules
cat /etc/suricata/rules/cron.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/cron.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
