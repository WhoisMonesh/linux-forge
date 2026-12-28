```bash
grep -n 'LEGACY_DRIFT_TC165' /opt/tomcat-jobs/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC165|name="jdbc/jobsDS"|g' /opt/tomcat-jobs/conf/context.xml
grep -n 'context' /opt/tomcat-jobs/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-jobs/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC165`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
