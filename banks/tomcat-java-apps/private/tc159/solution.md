```bash
mkdir -p /opt/tomcat-hr/conf
cat <<'EOF' > /opt/tomcat-hr/conf/context.xml
<Context>
  <Resource name="jdbc/hrDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/hr" />
</Context>
EOF
```
