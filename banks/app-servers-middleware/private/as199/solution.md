```bash
grep -n '19999' /etc/uwsgi/apps-available/hr.ini
sed -i 's|19999|8699|g' /etc/uwsgi/apps-available/hr.ini
cat /etc/uwsgi/apps-available/hr.ini
```

**Root cause & fix:** The pre-staged file `/etc/uwsgi/apps-available/hr.ini` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
