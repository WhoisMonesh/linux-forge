```bash
grep -n 'LEGACY_DRIFT_RH112' /etc/systemd/system/watch-iam.path
sed -i 's|LEGACY_DRIFT_RH112|PathChanged=/opt/watch/iam|g' /etc/systemd/system/watch-iam.path
cat /etc/systemd/system/watch-iam.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-iam.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH112`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
