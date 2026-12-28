```bash
grep -n '19999' /etc/gunicorn.d/hr.py
sed -i 's|19999|8659|g' /etc/gunicorn.d/hr.py
head -n 30 /etc/gunicorn.d/hr.py
```

**Root cause & fix:** The pre-staged file `/etc/gunicorn.d/hr.py` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
