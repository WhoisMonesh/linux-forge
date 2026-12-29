```bash
grep -n 'insecure_default_opt' /etc/issue.net
sed -i 's|insecure_default_opt|Authorized access only|g' /etc/issue.net
cat /etc/issue.net
```

**Root cause & fix:** The pre-staged file `/etc/issue.net` contained a drifted/misconfigured value (`insecure_default_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
