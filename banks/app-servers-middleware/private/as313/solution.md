```bash
grep -n '19999' /etc/varnish/vcl.d/fraud.vcl
sed -i 's|19999|8813|g' /etc/varnish/vcl.d/fraud.vcl
cat /etc/varnish/vcl.d/fraud.vcl
```

**Root cause & fix:** The pre-staged file `/etc/varnish/vcl.d/fraud.vcl` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
