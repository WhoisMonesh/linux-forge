```bash
grep -n 'LEGACY_DRIFT_RH063' /etc/systemd/system/watch-acct.path
sed -i 's|LEGACY_DRIFT_RH063|PathChanged=/opt/watch/acct|g' /etc/systemd/system/watch-acct.path
cat /etc/systemd/system/watch-acct.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-acct.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH063`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
