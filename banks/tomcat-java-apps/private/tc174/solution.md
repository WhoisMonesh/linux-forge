```bash
mkdir -p /opt/tomcat-members/conf
cat <<'EOF' > /opt/tomcat-members/conf/context.xml
<Context>
  <Resource name="jdbc/membersDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/members" />
</Context>
EOF
```
