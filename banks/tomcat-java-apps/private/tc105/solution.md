```bash
grep -n 'LEGACY_DRIFT_TC105' /opt/tomcat-jobs/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC105|-Xmx1536m|g' /opt/tomcat-jobs/bin/setenv.sh
chmod +x /opt/tomcat-jobs/bin/setenv.sh
ls -l /opt/tomcat-jobs/bin/setenv.sh && head -n 25 /opt/tomcat-jobs/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-jobs/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC105`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
