```bash
grep -n 'LEGACY_DRIFT_O078' /opt/sre/slos/webhook-delivery.md
sed -i 's|LEGACY_DRIFT_O078|99.9%|g' /opt/sre/slos/webhook-delivery.md
cat /opt/sre/slos/webhook-delivery.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/webhook-delivery.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_O078`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
