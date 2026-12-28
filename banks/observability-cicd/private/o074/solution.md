```bash
grep -n 'LEGACY_DRIFT_O074' /opt/sre/slos/checkout-availability.md
sed -i 's|LEGACY_DRIFT_O074|99.99%|g' /opt/sre/slos/checkout-availability.md
cat /opt/sre/slos/checkout-availability.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/checkout-availability.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_O074`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
