```bash
grep -n 'restart_policy_never' /etc/tmpfiles.d/arch.conf
sed -i 's|restart_policy_never|/run/arch|g' /etc/tmpfiles.d/arch.conf
cat /etc/tmpfiles.d/arch.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/arch.conf` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
