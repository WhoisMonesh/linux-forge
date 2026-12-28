```bash
grep -n '19999' /etc/php/8.3/fpm/pool.d/dashboard.conf
sed -i 's|19999|8759|g' /etc/php/8.3/fpm/pool.d/dashboard.conf
cat /etc/php/8.3/fpm/pool.d/dashboard.conf
```

**Root cause & fix:** The pre-staged file `/etc/php/8.3/fpm/pool.d/dashboard.conf` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
