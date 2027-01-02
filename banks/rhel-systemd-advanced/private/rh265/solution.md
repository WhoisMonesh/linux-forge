```bash
grep -n 'restart_policy_never' /etc/udev/rules.d/99-cart.rules
sed -i 's|restart_policy_never|ID_SERIAL}=="cart"|g' /etc/udev/rules.d/99-cart.rules
cat /etc/udev/rules.d/99-cart.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-cart.rules` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
