```bash
mkdir -p /opt/tomcat-auth/conf
cat <<'EOF' > /opt/tomcat-auth/conf/context.xml
<Context>
  <Resource name="jdbc/authDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/auth" />
</Context>
EOF
```
