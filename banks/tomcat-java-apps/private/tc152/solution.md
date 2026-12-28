```bash
mkdir -p /opt/tomcat-forum/conf
cat <<'EOF' > /opt/tomcat-forum/conf/context.xml
<Context>
  <Resource name="jdbc/forumDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/forum" />
</Context>
EOF
```
