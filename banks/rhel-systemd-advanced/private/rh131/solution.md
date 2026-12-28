```bash
grep -n 'LEGACY_DRIFT_RH131' /etc/systemd/system/app-auth.slice
sed -i 's|LEGACY_DRIFT_RH131|Description=Slice auth|g' /etc/systemd/system/app-auth.slice
cat /etc/systemd/system/app-auth.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-auth.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH131`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
