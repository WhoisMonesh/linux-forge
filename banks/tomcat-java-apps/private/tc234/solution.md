```bash
mkdir -p /opt/tomcat-members/conf
cat <<'EOF' > /opt/tomcat-members/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-members" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-members/conf/tomcat-users.xml
```
