```bash
grep -n 'LEGACY_DRIFT_ED305' /etc/suricata/rules/kiosk.rules
sed -i 's|LEGACY_DRIFT_ED305|Probe kiosk|g' /etc/suricata/rules/kiosk.rules
cat /etc/suricata/rules/kiosk.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/kiosk.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED305`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
