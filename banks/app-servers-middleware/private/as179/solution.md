```bash
grep -n '19999' /etc/uwsgi/apps-available/dashboard.ini
sed -i 's|19999|8679|g' /etc/uwsgi/apps-available/dashboard.ini
cat /etc/uwsgi/apps-available/dashboard.ini
```

**Root cause & fix:** The pre-staged file `/etc/uwsgi/apps-available/dashboard.ini` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
