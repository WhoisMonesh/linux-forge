```bash
grep -n 'LEGACY_DRIFT_RH121' /etc/systemd/system/watch-mail.path
sed -i 's|LEGACY_DRIFT_RH121|PathChanged=/opt/watch/mail|g' /etc/systemd/system/watch-mail.path
cat /etc/systemd/system/watch-mail.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-mail.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH121`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
