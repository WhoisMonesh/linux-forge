```bash
grep -n '19999' /etc/haproxy/conf.d/data.cfg
sed -i 's|19999|8520|g' /etc/haproxy/conf.d/data.cfg
cat /etc/haproxy/conf.d/data.cfg
```

**Root cause & fix:** The pre-staged file `/etc/haproxy/conf.d/data.cfg` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
