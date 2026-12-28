```bash
grep -n 'LEGACY_DRIFT_O082' /opt/sre/slos/backup-rpo.md
sed -i 's|LEGACY_DRIFT_O082|5m|g' /opt/sre/slos/backup-rpo.md
cat /opt/sre/slos/backup-rpo.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/backup-rpo.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_O082`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
