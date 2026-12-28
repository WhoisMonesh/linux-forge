```bash
grep -n 'LEGACY_DRIFT_RH149' /etc/systemd/system/app-crm.slice
sed -i 's|LEGACY_DRIFT_RH149|Description=Slice crm|g' /etc/systemd/system/app-crm.slice
cat /etc/systemd/system/app-crm.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-crm.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH149`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
