```bash
mkdir -p /opt/tomcat-oauth/conf
cat <<'EOF' > /opt/tomcat-oauth/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-oauth" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-oauth/conf/tomcat-users.xml
```
