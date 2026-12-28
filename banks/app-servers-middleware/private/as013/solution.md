```bash
grep -n '19999' /etc/haproxy/conf.d/cdn.cfg
sed -i 's|19999|8513|g' /etc/haproxy/conf.d/cdn.cfg
cat /etc/haproxy/conf.d/cdn.cfg
```

**Root cause & fix:** The pre-staged file `/etc/haproxy/conf.d/cdn.cfg` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
