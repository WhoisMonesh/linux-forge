```bash
mkdir -p /opt/tomcat-helpdesk/conf
cat <<'EOF' > /opt/tomcat-helpdesk/conf/context.xml
<Context>
  <Resource name="jdbc/helpdeskDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/helpdesk" />
</Context>
EOF
```
