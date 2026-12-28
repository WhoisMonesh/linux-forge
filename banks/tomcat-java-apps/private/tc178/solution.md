```bash
mkdir -p /opt/tomcat-oauth/conf
cat <<'EOF' > /opt/tomcat-oauth/conf/context.xml
<Context>
  <Resource name="jdbc/oauthDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/oauth" />
</Context>
EOF
```
