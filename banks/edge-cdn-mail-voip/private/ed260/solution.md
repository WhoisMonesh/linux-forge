```bash
grep -n 'LEGACY_DRIFT_ED260' /etc/suricata/rules/blob.rules
sed -i 's|LEGACY_DRIFT_ED260|Probe blob|g' /etc/suricata/rules/blob.rules
cat /etc/suricata/rules/blob.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/blob.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED260`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
