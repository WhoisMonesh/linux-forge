```bash
grep -n 'LEGACY_DRIFT_TC069' /opt/tomcat-blog/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC069|-Xmx512m|g' /opt/tomcat-blog/bin/setenv.sh
chmod +x /opt/tomcat-blog/bin/setenv.sh
ls -l /opt/tomcat-blog/bin/setenv.sh && head -n 25 /opt/tomcat-blog/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-blog/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC069`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
