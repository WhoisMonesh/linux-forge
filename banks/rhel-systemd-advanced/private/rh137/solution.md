```bash
grep -n 'restart_policy_never' /etc/systemd/system/app-boot.slice
sed -i 's|restart_policy_never|Description=Slice boot|g' /etc/systemd/system/app-boot.slice
cat /etc/systemd/system/app-boot.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-boot.slice` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
