```bash
grep -n '19999' /etc/gunicorn.d/helpdesk.py
sed -i 's|19999|8658|g' /etc/gunicorn.d/helpdesk.py
head -n 30 /etc/gunicorn.d/helpdesk.py
```

**Root cause & fix:** The pre-staged file `/etc/gunicorn.d/helpdesk.py` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
