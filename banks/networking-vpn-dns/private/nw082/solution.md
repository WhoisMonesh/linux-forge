```bash
grep -n 'LEGACY_DRIFT_NW082' /etc/coredns/conf.d/echo.corefile
sed -i 's|LEGACY_DRIFT_NW082|echo.local:53|g' /etc/coredns/conf.d/echo.corefile
cat /etc/coredns/conf.d/echo.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/echo.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW082`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
