```bash
grep -n '19999' /etc/gunicorn.d/crm.py
sed -i 's|19999|8638|g' /etc/gunicorn.d/crm.py
head -n 30 /etc/gunicorn.d/crm.py
```

**Root cause & fix:** The pre-staged file `/etc/gunicorn.d/crm.py` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
