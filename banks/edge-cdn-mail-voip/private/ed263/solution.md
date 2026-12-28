```bash
grep -n 'LEGACY_DRIFT_ED263' /etc/suricata/rules/cache.rules
sed -i 's|LEGACY_DRIFT_ED263|Probe cache|g' /etc/suricata/rules/cache.rules
cat /etc/suricata/rules/cache.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/cache.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED263`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
