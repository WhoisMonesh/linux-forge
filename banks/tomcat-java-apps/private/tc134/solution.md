```bash
mkdir -p /opt/tomcat-chat/conf
cat <<'EOF' > /opt/tomcat-chat/conf/context.xml
<Context>
  <Resource name="jdbc/chatDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/chat" />
</Context>
EOF
```
