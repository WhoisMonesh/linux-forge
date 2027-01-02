```bash
grep -n 'restart_policy_never' /etc/tmpfiles.d/kiosk.conf
sed -i 's|restart_policy_never|/run/kiosk|g' /etc/tmpfiles.d/kiosk.conf
cat /etc/tmpfiles.d/kiosk.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/kiosk.conf` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
