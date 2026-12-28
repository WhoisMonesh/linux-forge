```bash
grep -n 'LEGACY_DRIFT_SE199' /etc/apparmor.d/local/boot
sed -i 's|LEGACY_DRIFT_SE199|/usr/local/bin/boot|g' /etc/apparmor.d/local/boot
cat /etc/apparmor.d/local/boot
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/boot` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE199`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
