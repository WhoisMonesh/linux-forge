```bash
grep -n 'LEGACY_DRIFT_O041' /opt/logging/worker-jobs.yml
sed -i 's|LEGACY_DRIFT_O041|name: worker-jobs|g' /opt/logging/worker-jobs.yml
cat /opt/logging/worker-jobs.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/worker-jobs.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O041`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
