```bash
grep -n 'restart_policy_never' /etc/systemd/system/app-chat.slice
sed -i 's|restart_policy_never|Description=Slice chat|g' /etc/systemd/system/app-chat.slice
cat /etc/systemd/system/app-chat.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-chat.slice` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
