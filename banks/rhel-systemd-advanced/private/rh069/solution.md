```bash
grep -n 'LEGACY_DRIFT_RH069' /etc/systemd/system/watch-auth.path
sed -i 's|LEGACY_DRIFT_RH069|PathChanged=/opt/watch/auth|g' /etc/systemd/system/watch-auth.path
cat /etc/systemd/system/watch-auth.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-auth.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH069`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
