```bash
grep -n '19999' /etc/uwsgi/apps-available/erp.ini
sed -i 's|19999|8684|g' /etc/uwsgi/apps-available/erp.ini
cat /etc/uwsgi/apps-available/erp.ini
```

**Root cause & fix:** The pre-staged file `/etc/uwsgi/apps-available/erp.ini` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
