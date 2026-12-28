```bash
grep -n '19999' /etc/gunicorn.d/feed.py
sed -i 's|19999|8647|g' /etc/gunicorn.d/feed.py
head -n 30 /etc/gunicorn.d/feed.py
```

**Root cause & fix:** The pre-staged file `/etc/gunicorn.d/feed.py` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
