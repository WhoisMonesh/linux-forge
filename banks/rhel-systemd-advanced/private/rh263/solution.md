```bash
grep -n 'restart_policy_never' /etc/udev/rules.d/99-cache.rules
sed -i 's|restart_policy_never|ID_SERIAL}=="cache"|g' /etc/udev/rules.d/99-cache.rules
cat /etc/udev/rules.d/99-cache.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-cache.rules` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
