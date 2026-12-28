```bash
mkdir -p /opt/tomcat-email/conf
cat <<'EOF' > /opt/tomcat-email/conf/context.xml
<Context>
  <Resource name="jdbc/emailDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/email" />
</Context>
EOF
```
