```bash
mkdir -p /opt/tomcat-auth/conf
cat <<'EOF' > /opt/tomcat-auth/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-auth" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-auth/conf/tomcat-users.xml
```
