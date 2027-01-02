```bash
grep -n 'restart_policy_never' /etc/systemd/system/app-cart.slice
sed -i 's|restart_policy_never|Description=Slice cart|g' /etc/systemd/system/app-cart.slice
cat /etc/systemd/system/app-cart.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-cart.slice` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
