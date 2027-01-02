```bash
grep -n 'restart_policy_never' /etc/tmpfiles.d/hook.conf
sed -i 's|restart_policy_never|/run/hook|g' /etc/tmpfiles.d/hook.conf
cat /etc/tmpfiles.d/hook.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/hook.conf` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
