```bash
mkdir -p /opt/tomcat-forms/conf
cat <<'EOF' > /opt/tomcat-forms/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-forms" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-forms/conf/tomcat-users.xml
```
