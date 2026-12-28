```bash
mkdir -p /opt/tomcat-identity/conf
cat <<'EOF' > /opt/tomcat-identity/conf/context.xml
<Context>
  <Resource name="jdbc/identityDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/identity" />
</Context>
EOF
```
