```bash
grep -n 'LEGACY_DRIFT_RH183' /etc/systemd/system/app-mail.slice
sed -i 's|LEGACY_DRIFT_RH183|Description=Slice mail|g' /etc/systemd/system/app-mail.slice
cat /etc/systemd/system/app-mail.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-mail.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH183`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
