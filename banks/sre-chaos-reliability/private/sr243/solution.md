```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/kiosk.md
sed -i 's|deprecated_slo_val|Runbook: kiosk|g' /opt/sre/runbooks/kiosk.md
cat /opt/sre/runbooks/kiosk.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/kiosk.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
