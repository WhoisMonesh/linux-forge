```bash
grep -n '19999' /etc/gunicorn.d/data.py
sed -i 's|19999|8640|g' /etc/gunicorn.d/data.py
head -n 30 /etc/gunicorn.d/data.py
```

**Root cause & fix:** The pre-staged file `/etc/gunicorn.d/data.py` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
