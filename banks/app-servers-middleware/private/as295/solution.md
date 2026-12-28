```bash
grep -n '19999' /etc/varnish/vcl.d/checkout.vcl
sed -i 's|19999|8795|g' /etc/varnish/vcl.d/checkout.vcl
cat /etc/varnish/vcl.d/checkout.vcl
```

**Root cause & fix:** The pre-staged file `/etc/varnish/vcl.d/checkout.vcl` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
