```bash
grep -n 'restart_policy_never' /etc/systemd/system/app-bak.slice
sed -i 's|restart_policy_never|Description=Slice bak|g' /etc/systemd/system/app-bak.slice
cat /etc/systemd/system/app-bak.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-bak.slice` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
