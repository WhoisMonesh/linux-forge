```bash
grep -n '19999' /etc/haproxy/conf.d/finance.cfg
sed -i 's|19999|8529|g' /etc/haproxy/conf.d/finance.cfg
cat /etc/haproxy/conf.d/finance.cfg
```

**Root cause & fix:** The pre-staged file `/etc/haproxy/conf.d/finance.cfg` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
