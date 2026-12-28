package linuxsim

import (
	"path/filepath"
	"strings"
	"testing"
)

func TestRootUserAndPermissionsWorkflow(t *testing.T) {
	dir := filepath.Join(t.TempDir(), "sb")
	sb, err := OpenSandbox(dir, "test-node", "root")
	if err != nil {
		t.Fatal(err)
	}
	s := sb.NewSession("root")

	// Create group + user + home dir + supplementary group
	if _, errOut, code := sb.Exec(s, "groupadd -g 2050 devops && useradd -m -s /bin/bash -G devops,sudo alice"); code != 0 {
		t.Fatalf("useradd failed (%d): %s", code, errOut)
	}
	out, _, code := sb.Exec(s, "id alice")
	if code != 0 || !strings.Contains(out, "devops") || !strings.Contains(out, "sudo") {
		t.Fatalf("unexpected id output: %q (code=%d)", out, code)
	}

	// SGID directory + ACL + immutable flag
	if _, errOut, code := sb.Exec(s, "mkdir -p /srv/team && chown root:devops /srv/team && chmod 2770 /srv/team && setfacl -m u:alice:rwx /srv/team"); code != 0 {
		t.Fatalf("perm setup failed: %s", errOut)
	}
	m, u, g, ok := sb.FileMeta("/srv/team")
	if !ok || u != "root" || g != "devops" || m.Mode != 0o2770 {
		t.Fatalf("unexpected meta: %+v owner=%s:%s ok=%v", m, u, g, ok)
	}

	// Immutable prevents writes even by root
	sb.Exec(s, "echo secret > /etc/lock.conf && chattr +i /etc/lock.conf")
	_, errOut, _ := sb.Exec(s, "echo tamper > /etc/lock.conf")
	if !strings.Contains(errOut, "immutable") {
		t.Fatalf("expected immutable error, got: %q", errOut)
	}

	// Switch user with su and back with exit
	sb.Exec(s, "su - alice")
	out, _, _ = sb.Exec(s, "whoami")
	if strings.TrimSpace(out) != "alice" {
		t.Fatalf("expected alice, got %q", out)
	}
	sb.Exec(s, "exit")
	out, _, _ = sb.Exec(s, "whoami")
	if strings.TrimSpace(out) != "root" {
		t.Fatalf("expected root after exit, got %q", out)
	}
}

func TestSystemdLVMUFWPipesAndScripts(t *testing.T) {
	dir := filepath.Join(t.TempDir(), "sb2")
	sb, err := OpenSandbox(dir, "srv-01", "root")
	if err != nil {
		t.Fatal(err)
	}
	s := sb.NewSession("root")

	// LVM flow
	if _, e, code := sb.Exec(s, "pvcreate /dev/sdb && vgcreate vg_data /dev/sdb && lvcreate -L 10G -n lv_app vg_data && mkfs.ext4 /dev/vg_data/lv_app && mount /dev/vg_data/lv_app /data"); code != 0 {
		t.Fatalf("LVM flow failed (%d): %s", code, e)
	}
	out, _, _ := sb.Exec(s, "lvs")
	if !strings.Contains(out, "lv_app") {
		t.Fatalf("expected lv_app in lvs: %q", out)
	}

	// UFW
	sb.Exec(s, "ufw allow 443/tcp")
	out, _, _ = sb.Exec(s, "ufw status")
	if !strings.Contains(out, "443/tcp") {
		t.Fatalf("expected 443/tcp in ufw status: %q", out)
	}

	// Log pipeline
	out, _, _ = sb.Exec(s, "grep 'Failed password' /var/log/auth.log | wc -l")
	if strings.TrimSpace(out) != "5" {
		t.Fatalf("expected 5 failed passwords, got %q", out)
	}

	// Custom systemd unit + daemon-reload + enable --now
	sb.Exec(s, "cat <<'EOF' > /etc/systemd/system/myapp.service\n[Unit]\nDescription=My App\n[Service]\nExecStart=/usr/local/bin/myapp\n[Install]\nWantedBy=multi-user.target\nEOF")
	sb.Exec(s, "systemctl daemon-reload && systemctl enable --now myapp.service")
	u, ok := sb.GetUnit("myapp.service")
	if !ok || u.Active != "active" || !u.Enabled {
		t.Fatalf("expected active & enabled myapp.service, got %+v ok=%v", u, ok)
	}

	// Heredoc + bash script execution
	sb.Exec(s, "cat <<'EOF' > /tmp/hi.sh\n#!/bin/bash\nfor x in a b c; do\n  echo item-$x\ndone\nEOF\nchmod +x /tmp/hi.sh")
	out, e, code := sb.Exec(s, "/tmp/hi.sh")
	if code != 0 || !strings.Contains(out, "item-c") {
		t.Fatalf("script failed (%d): out=%q err=%q", code, out, e)
	}

	// PostgreSQL heredoc config creation
	if d := detectHeredocDelim("cat <<'EOF' > /etc/postgresql/16/main/conf.d/jobs.conf"); d != "EOF" {
		t.Fatalf("expected EOF delim, got %q", d)
	}
	if d := detectHeredocDelim("cat <<-END > /tmp/x"); d != "END" {
		t.Fatalf("expected END delim, got %q", d)
	}
	sb.Exec(s, "mkdir -p /etc/postgresql/16/main/conf.d")
	if _, e, code := sb.Exec(s, "cat <<'EOF' > /etc/postgresql/16/main/conf.d/jobs.conf\n# tuning for jobs\nmax_connections = 200\nshared_buffers = 1GB\nwork_mem = 16MB\nEOF"); code != 0 {
		t.Fatalf("postgres heredoc failed (%d): %s", code, e)
	}
	cfg, err := sb.ReadFile("/etc/postgresql/16/main/conf.d/jobs.conf")
	if err != nil || !strings.Contains(cfg, "max_connections = 200") || !strings.Contains(cfg, "work_mem = 16MB") {
		t.Fatalf("unexpected jobs.conf: err=%v content=%q", err, cfg)
	}

	// Dynamic kubectl reflects real /opt/k8s-fix YAML manifests (CrashLoopBackOff -> Running!)
	sb.Exec(s, "mkdir -p /opt/k8s-fix")
	sb.Exec(s, "cat <<'EOF' > /opt/k8s-fix/crash-mesh.yaml\napiVersion: apps/v1\nkind: Deployment\nmetadata:\n  name: mesh-deploy\n  namespace: prod\nspec:\n  template:\n    spec:\n      containers:\n        - name: mesh\n          command: [\"/bin/broken_cmd\"]\nEOF")
	out, _, _ = sb.Exec(s, "kubectl get pods -A")
	if !strings.Contains(out, "mesh-deploy") || !strings.Contains(out, "CrashLoopBackOff") {
		t.Fatalf("expected CrashLoopBackOff for mesh-deploy, got: %q", out)
	}
	sb.Exec(s, "sed -i 's|broken_cmd|sh|g' /opt/k8s-fix/crash-mesh.yaml")
	out, _, _ = sb.Exec(s, "kubectl get pods -A")
	if !strings.Contains(out, "mesh-deploy") || !strings.Contains(out, "Running") {
		t.Fatalf("expected Running after fix, got: %q", out)
	}

	// Real ansible-playbook execution: fails on LEGACY_DRIFT_, applies package install cleanly after fix!
	sb.Exec(s, "mkdir -p /opt/ansible/playbooks")
	sb.Exec(s, "cat <<'EOF' > /opt/ansible/playbooks/install-tmux.yml\n---\n- name: Install Tmux Multiplexer Playbook\n  hosts: all\n  become: true\n  tasks:\n    - name: Execute install-tmux\n      ansible.builtin.debug:\n        msg: \"LEGACY_DRIFT_A041\"\nEOF")
	if _, _, code := sb.Exec(s, "ansible-playbook /opt/ansible/playbooks/install-tmux.yml"); code == 0 {
		t.Fatalf("expected ansible-playbook to fail on LEGACY_DRIFT_A041")
	}
	if _, _, code := sb.Exec(s, "tmux -V"); code != 127 {
		t.Fatalf("expected tmux -V to fail with 127 before install, got %d", code)
	}
	if _, _, code := sb.Exec(s, "which tmux"); code == 0 {
		t.Fatalf("expected which tmux to fail before install")
	}
	sb.Exec(s, "sed -i 's|LEGACY_DRIFT_A041|Applying tmux|g' /opt/ansible/playbooks/install-tmux.yml")
	out, e, code = sb.Exec(s, "ansible-playbook --check /opt/ansible/playbooks/install-tmux.yml")
	if code != 0 || !strings.Contains(out, "check mode") {
		t.Fatalf("expected check mode success, got code=%d out=%q err=%q", code, out, e)
	}
	if sb.StateSnapshot().Packages["tmux"].Installed {
		t.Fatalf("check mode must not mutate package state")
	}
	out, e, code = sb.Exec(s, "ansible-playbook -i localhost, -c local /opt/ansible/playbooks/install-tmux.yml")
	if code != 0 || !strings.Contains(out, "Execute install-tmux") {
		t.Fatalf("expected ansible-playbook success, got code=%d out=%q err=%q", code, out, e)
	}
	if strings.Contains(e, "WARNING") {
		t.Fatalf("inline inventory -i localhost, must not warn, got stderr=%q", e)
	}
	if strings.Contains(out, "TASK [Install Tmux Multiplexer Playbook]") {
		t.Fatalf("play header must not be printed as a TASK, got out=%q", out)
	}
	if !sb.StateSnapshot().Packages["tmux"].Installed {
		t.Fatalf("expected tmux to be marked installed after ansible-playbook")
	}
	if tout, terr, tcode := sb.Exec(s, "tmux -V"); tcode != 0 || !strings.Contains(tout, "tmux 3.4") {
		t.Fatalf("expected tmux -V -> 'tmux 3.4' after install, got code=%d out=%q err=%q", tcode, tout, terr)
	}
	if wout, _, wcode := sb.Exec(s, "which tmux"); wcode != 0 || strings.TrimSpace(wout) != "/usr/bin/tmux" {
		t.Fatalf("expected which tmux -> /usr/bin/tmux, got code=%d out=%q", wcode, wout)
	}

	// Real terraform parsing: rejects LEGACY_RESOURCE_, plans/applies real resources into terraform.tfstate!
	sb.Exec(s, "mkdir -p /opt/terraform/resources")
	sb.Exec(s, "cat <<'EOF' > /opt/terraform/resources/aws_vpc_main.tf\nLEGACY_RESOURCE_t001 {\n  cidr_block = \"10.0.0.0/16\"\n}\nEOF")
	s.Cwd = "/opt/terraform/resources"
	if _, _, code := sb.Exec(s, "terraform validate"); code == 0 {
		t.Fatalf("expected terraform validate to fail on LEGACY_RESOURCE_")
	}
	sb.Exec(s, "sed -i 's|LEGACY_RESOURCE_t001|resource \"aws_vpc\" \"main\"|g' /opt/terraform/resources/aws_vpc_main.tf")
	out, e, code = sb.Exec(s, "terraform validate")
	if code != 0 || !strings.Contains(out, "Success!") {
		t.Fatalf("expected terraform validate success, got code=%d out=%q err=%q", code, out, e)
	}
	out, _, code = sb.Exec(s, "terraform apply")
	if code != 0 || !strings.Contains(out, "aws_vpc.main") || !strings.Contains(out, "1 added") {
		t.Fatalf("expected terraform apply to create aws_vpc.main, got code=%d out=%q", code, out)
	}
	out, _, code = sb.Exec(s, "terraform state list")
	if code != 0 || !strings.Contains(out, "aws_vpc.main") {
		t.Fatalf("expected terraform state list to show aws_vpc.main, got code=%d out=%q", code, out)
	}
	out, _, code = sb.Exec(s, "terraform --help")
	if code != 0 || !strings.Contains(out, "validate") || !strings.Contains(out, "apply") {
		t.Fatalf("expected terraform --help output, got code=%d out=%q", code, out)
	}
	if vout, _, vcode := sb.Exec(s, "terraform version"); vcode != 0 || !strings.Contains(vout, "Terraform v") {
		t.Fatalf("expected terraform version output, got code=%d out=%q", vcode, vout)
	}

	// Real apachectl configtest + -S scanning staged VirtualHosts
	sb.Exec(s, "mkdir -p /etc/apache2/sites-available /etc/apache2/sites-enabled")
	sb.Exec(s, "cat <<'EOF' > /etc/apache2/sites-available/accounts.conf\n<VirtualHost *:80>\n  ServerName legacy-ap001.invalid\n</VirtualHost>\nEOF")
	if _, _, acode := sb.Exec(s, "apachectl configtest"); acode == 0 {
		t.Fatalf("expected apachectl configtest to fail on legacy-ap001.invalid")
	}
	sb.Exec(s, "sed -i 's|legacy-ap001.invalid|accounts.corp.internal|g' /etc/apache2/sites-available/accounts.conf")
	if _, aerr, acode := sb.Exec(s, "apachectl configtest"); acode != 0 || !strings.Contains(aerr, "Syntax OK") {
		t.Fatalf("expected apachectl configtest Syntax OK, got code=%d err=%q", acode, aerr)
	}
	if sout, _, scode := sb.Exec(s, "apachectl -S"); scode != 0 || !strings.Contains(sout, "accounts.corp.internal") {
		t.Fatalf("expected apachectl -S to list accounts.corp.internal, got code=%d out=%q", scode, sout)
	}

	// Real haproxy -c -f validation
	sb.Exec(s, "mkdir -p /etc/haproxy")
	sb.Exec(s, "cat <<'EOF' > /etc/haproxy/test.cfg\nfrontend app\n  bind *:19999\nEOF")
	if _, _, hcode := sb.Exec(s, "haproxy -c -f /etc/haproxy/test.cfg"); hcode == 0 {
		t.Fatalf("expected haproxy -c -f to fail on 19999")
	}
	sb.Exec(s, "sed -i 's|19999|8080|g' /etc/haproxy/test.cfg")
	if hout, _, hcode := sb.Exec(s, "haproxy -c -f /etc/haproxy/test.cfg"); hcode != 0 || !strings.Contains(hout, "valid") {
		t.Fatalf("expected haproxy -c -f valid, got code=%d out=%q", hcode, hout)
	}
}
