```bash
grep -n 'restart_policy_never' /etc/tmpfiles.d/cron.conf
sed -i 's|restart_policy_never|/run/cron|g' /etc/tmpfiles.d/cron.conf
cat /etc/tmpfiles.d/cron.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/cron.conf` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
