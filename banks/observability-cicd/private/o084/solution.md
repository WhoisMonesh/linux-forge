```bash
grep -n 'LEGACY_DRIFT_O084' /opt/sre/slos/dns-availability.md
sed -i 's|LEGACY_DRIFT_O084|99.99%|g' /opt/sre/slos/dns-availability.md
cat /opt/sre/slos/dns-availability.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/dns-availability.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_O084`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
