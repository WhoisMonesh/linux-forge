```bash
grep -n '19999' /etc/haproxy/conf.d/cart.cfg
sed -i 's|19999|8511|g' /etc/haproxy/conf.d/cart.cfg
cat /etc/haproxy/conf.d/cart.cfg
```

**Root cause & fix:** The pre-staged file `/etc/haproxy/conf.d/cart.cfg` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
