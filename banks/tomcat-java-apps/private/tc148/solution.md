```bash
mkdir -p /opt/tomcat-files/conf
cat <<'EOF' > /opt/tomcat-files/conf/context.xml
<Context>
  <Resource name="jdbc/filesDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/files" />
</Context>
EOF
```
