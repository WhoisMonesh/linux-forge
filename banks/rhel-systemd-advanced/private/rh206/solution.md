```bash
grep -n 'LEGACY_DRIFT_RH206' /etc/tmpfiles.d/chat.conf
sed -i 's|LEGACY_DRIFT_RH206|/run/chat|g' /etc/tmpfiles.d/chat.conf
cat /etc/tmpfiles.d/chat.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/chat.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH206`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
