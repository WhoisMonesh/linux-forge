```bash
grep -n 'restart_policy_never' /etc/systemd/system/watch-iam.path
sed -i 's|restart_policy_never|PathChanged=/opt/watch/iam|g' /etc/systemd/system/watch-iam.path
cat /etc/systemd/system/watch-iam.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-iam.path` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
