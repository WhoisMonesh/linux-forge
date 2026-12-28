```bash
grep -n 'LEGACY_DRIFT_RH159' /etc/systemd/system/app-fed.slice
sed -i 's|LEGACY_DRIFT_RH159|Description=Slice fed|g' /etc/systemd/system/app-fed.slice
cat /etc/systemd/system/app-fed.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-fed.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH159`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
