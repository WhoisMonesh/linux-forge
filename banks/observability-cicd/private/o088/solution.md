```bash
grep -n 'LEGACY_DRIFT_O088' /opt/sre/slos/incident-mttr.md
sed -i 's|LEGACY_DRIFT_O088|30m|g' /opt/sre/slos/incident-mttr.md
cat /opt/sre/slos/incident-mttr.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/incident-mttr.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_O088`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
