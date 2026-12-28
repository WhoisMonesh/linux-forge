```bash
grep -n 'LEGACY_DRIFT_TC271' /etc/systemd/system/tomcat-forms.service
sed -i 's|LEGACY_DRIFT_TC271|Description=Apache Tomcat for forms|g' /etc/systemd/system/tomcat-forms.service
cat /etc/systemd/system/tomcat-forms.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-forms.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC271`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
