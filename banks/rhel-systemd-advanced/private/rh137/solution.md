```bash
grep -n 'LEGACY_DRIFT_RH137' /etc/systemd/system/app-boot.slice
sed -i 's|LEGACY_DRIFT_RH137|Description=Slice boot|g' /etc/systemd/system/app-boot.slice
cat /etc/systemd/system/app-boot.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-boot.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH137`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
