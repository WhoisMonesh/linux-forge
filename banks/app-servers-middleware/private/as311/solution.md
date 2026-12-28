```bash
grep -n '19999' /etc/varnish/vcl.d/forms.vcl
sed -i 's|19999|8811|g' /etc/varnish/vcl.d/forms.vcl
cat /etc/varnish/vcl.d/forms.vcl
```

**Root cause & fix:** The pre-staged file `/etc/varnish/vcl.d/forms.vcl` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
