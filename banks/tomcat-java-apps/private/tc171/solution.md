```bash
mkdir -p /opt/tomcat-mail/conf
cat <<'EOF' > /opt/tomcat-mail/conf/context.xml
<Context>
  <Resource name="jdbc/mailDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/mail" />
</Context>
EOF
```
