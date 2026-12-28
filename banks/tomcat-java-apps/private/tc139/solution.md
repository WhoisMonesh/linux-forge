```bash
mkdir -p /opt/tomcat-dashboard/conf
cat <<'EOF' > /opt/tomcat-dashboard/conf/context.xml
<Context>
  <Resource name="jdbc/dashboardDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/dashboard" />
</Context>
EOF
```
