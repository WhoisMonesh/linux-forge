```bash
grep -n '19999' /etc/gunicorn.d/finance.py
sed -i 's|19999|8649|g' /etc/gunicorn.d/finance.py
head -n 30 /etc/gunicorn.d/finance.py
```

**Root cause & fix:** The pre-staged file `/etc/gunicorn.d/finance.py` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
