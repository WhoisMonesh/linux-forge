```bash
grep -n '19999' /etc/haproxy/conf.d/auth.cfg
sed -i 's|19999|8507|g' /etc/haproxy/conf.d/auth.cfg
cat /etc/haproxy/conf.d/auth.cfg
```

**Root cause & fix:** The pre-staged file `/etc/haproxy/conf.d/auth.cfg` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
