```bash
grep -n 'LEGACY_DRIFT_ED274' /etc/suricata/rules/cron.rules
sed -i 's|LEGACY_DRIFT_ED274|Probe cron|g' /etc/suricata/rules/cron.rules
cat /etc/suricata/rules/cron.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/cron.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED274`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
