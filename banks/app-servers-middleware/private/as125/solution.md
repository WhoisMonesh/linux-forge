```bash
grep -n '19999' /etc/gunicorn.d/assets.py
sed -i 's|19999|8625|g' /etc/gunicorn.d/assets.py
head -n 30 /etc/gunicorn.d/assets.py
```

**Root cause & fix:** The pre-staged file `/etc/gunicorn.d/assets.py` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
