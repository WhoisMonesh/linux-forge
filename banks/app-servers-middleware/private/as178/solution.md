```bash
grep -n '19999' /etc/uwsgi/apps-available/crm.ini
sed -i 's|19999|8678|g' /etc/uwsgi/apps-available/crm.ini
cat /etc/uwsgi/apps-available/crm.ini
```

**Root cause & fix:** The pre-staged file `/etc/uwsgi/apps-available/crm.ini` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
