```bash
grep -n 'LEGACY_DRIFT_ED271' /etc/suricata/rules/cms.rules
sed -i 's|LEGACY_DRIFT_ED271|Probe cms|g' /etc/suricata/rules/cms.rules
cat /etc/suricata/rules/cms.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/cms.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED271`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
