```bash
grep -n 'LEGACY_DRIFT_SE227' /etc/apparmor.d/local/fw
sed -i 's|LEGACY_DRIFT_SE227|/usr/local/bin/fw|g' /etc/apparmor.d/local/fw
cat /etc/apparmor.d/local/fw
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/fw` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE227`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
