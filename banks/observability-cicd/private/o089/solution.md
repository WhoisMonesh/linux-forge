```bash
grep -n 'LEGACY_DRIFT_O089' /opt/sre/slos/deploy-lead-time.md
sed -i 's|LEGACY_DRIFT_O089|1h|g' /opt/sre/slos/deploy-lead-time.md
cat /opt/sre/slos/deploy-lead-time.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/deploy-lead-time.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_O089`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
