```bash
grep -n 'LEGACY_DRIFT_RH074' /etc/systemd/system/watch-blob.path
sed -i 's|LEGACY_DRIFT_RH074|PathChanged=/opt/watch/blob|g' /etc/systemd/system/watch-blob.path
cat /etc/systemd/system/watch-blob.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-blob.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH074`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
