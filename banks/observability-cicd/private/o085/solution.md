```bash
grep -n 'LEGACY_DRIFT_O085' /opt/sre/slos/cdn-cache-hit.md
sed -i 's|LEGACY_DRIFT_O085|95%|g' /opt/sre/slos/cdn-cache-hit.md
cat /opt/sre/slos/cdn-cache-hit.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/cdn-cache-hit.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_O085`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
