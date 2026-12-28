```bash
grep -n 'LEGACY_DRIFT_RH144' /etc/systemd/system/app-chat.slice
sed -i 's|LEGACY_DRIFT_RH144|Description=Slice chat|g' /etc/systemd/system/app-chat.slice
cat /etc/systemd/system/app-chat.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-chat.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH144`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
