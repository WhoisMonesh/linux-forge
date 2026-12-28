```bash
mkdir -p /opt/tomcat-feed/conf
cat <<'EOF' > /opt/tomcat-feed/conf/context.xml
<Context>
  <Resource name="jdbc/feedDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/feed" />
</Context>
EOF
```
