```bash
grep -n 'LEGACY_DRIFT_O073' /opt/sre/slos/api-availability.md
sed -i 's|LEGACY_DRIFT_O073|99.95%|g' /opt/sre/slos/api-availability.md
cat /opt/sre/slos/api-availability.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/api-availability.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_O073`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
