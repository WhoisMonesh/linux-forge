```bash
mkdir -p /opt/tomcat-notify/conf
cat <<'EOF' > /opt/tomcat-notify/conf/context.xml
<Context>
  <Resource name="jdbc/notifyDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/notify" />
</Context>
EOF
```
