```bash
grep -n 'LEGACY_DRIFT_RH082' /etc/systemd/system/watch-chat.path
sed -i 's|LEGACY_DRIFT_RH082|PathChanged=/opt/watch/chat|g' /etc/systemd/system/watch-chat.path
cat /etc/systemd/system/watch-chat.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-chat.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH082`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
