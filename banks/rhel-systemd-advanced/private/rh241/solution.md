```bash
grep -n 'restart_policy_never' /etc/tmpfiles.d/job.conf
sed -i 's|restart_policy_never|/run/job|g' /etc/tmpfiles.d/job.conf
cat /etc/tmpfiles.d/job.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/job.conf` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
