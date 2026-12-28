```bash
grep -n 'LEGACY_DRIFT_M097' /etc/cron.d/audit-export
sed -i 's|LEGACY_DRIFT_M097|30 2 * * * root /usr/local/bin/audit-export.sh|g' /etc/cron.d/audit-export
cat /etc/cron.d/audit-export
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/audit-export` contained a drifted/misconfigured value (`LEGACY_DRIFT_M097`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
