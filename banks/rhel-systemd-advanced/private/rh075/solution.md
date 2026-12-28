```bash
grep -n 'LEGACY_DRIFT_RH075' /etc/systemd/system/watch-boot.path
sed -i 's|LEGACY_DRIFT_RH075|PathChanged=/opt/watch/boot|g' /etc/systemd/system/watch-boot.path
cat /etc/systemd/system/watch-boot.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-boot.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH075`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
