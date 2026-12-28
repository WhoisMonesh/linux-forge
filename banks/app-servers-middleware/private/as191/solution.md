```bash
grep -n '19999' /etc/uwsgi/apps-available/forms.ini
sed -i 's|19999|8691|g' /etc/uwsgi/apps-available/forms.ini
cat /etc/uwsgi/apps-available/forms.ini
```

**Root cause & fix:** The pre-staged file `/etc/uwsgi/apps-available/forms.ini` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
