```bash
mkdir -p /opt/tomcat-downloads/conf
cat <<'EOF' > /opt/tomcat-downloads/conf/context.xml
<Context>
  <Resource name="jdbc/downloadsDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/downloads" />
</Context>
EOF
```
