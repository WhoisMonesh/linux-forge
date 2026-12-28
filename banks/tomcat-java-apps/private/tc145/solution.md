```bash
mkdir -p /opt/tomcat-events/conf
cat <<'EOF' > /opt/tomcat-events/conf/context.xml
<Context>
  <Resource name="jdbc/eventsDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/events" />
</Context>
EOF
```
