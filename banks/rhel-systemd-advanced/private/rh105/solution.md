```bash
grep -n 'LEGACY_DRIFT_RH105' /etc/systemd/system/watch-git.path
sed -i 's|LEGACY_DRIFT_RH105|PathChanged=/opt/watch/git|g' /etc/systemd/system/watch-git.path
cat /etc/systemd/system/watch-git.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-git.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH105`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
