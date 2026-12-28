```bash
mkdir -p /opt/tomcat-jobs/conf
cat <<'EOF' > /opt/tomcat-jobs/conf/context.xml
<Context>
  <Resource name="jdbc/jobsDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/jobs" />
</Context>
EOF
```
