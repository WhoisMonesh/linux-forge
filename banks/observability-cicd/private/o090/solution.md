```bash
grep -n 'LEGACY_DRIFT_O090' /opt/sre/slos/change-fail-rate.md
sed -i 's|LEGACY_DRIFT_O090|5%|g' /opt/sre/slos/change-fail-rate.md
cat /opt/sre/slos/change-fail-rate.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/change-fail-rate.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_O090`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
