package linuxsim

import (
	"encoding/json"
	"fmt"
	"path"
	"regexp"
	"strings"
)

func (sb *Sandbox) cmdAnsible(c *cmdCtx, args []string) {
	if len(args) == 0 || args[0] == "-h" || args[0] == "--help" {
		fmt.Fprintln(c.stdout, "usage: ansible <host-pattern> [-i inventory] [-m module] [-a args] [--version]")
		if len(args) == 0 {
			c.exit = 2
		}
		return
	}
	if args[0] == "--version" {
		fmt.Fprintln(c.stdout, "ansible [core 2.17.6]\n  python version = 3.12.3")
		return
	}
	host := args[0]
	inv := "/etc/ansible/hosts"
	mod := "ping"
	modArg := ""
	for i := 1; i < len(args); i++ {
		switch args[i] {
		case "-i":
			if i+1 < len(args) {
				inv = c.session.resolveVPath(args[i+1])
				i++
			}
		case "-m":
			if i+1 < len(args) {
				mod = args[i+1]
				i++
			}
		case "-a":
			if i+1 < len(args) {
				modArg = args[i+1]
				i++
			}
		}
	}
	if !sb.existsLocked(inv) {
		fmt.Fprintf(c.stderr, "[WARNING]: Unable to parse %s as an inventory source\n", inv)
		c.exit = 1
		return
	}
	switch mod {
	case "ping":
		fmt.Fprintf(c.stdout, "%s | SUCCESS => {\"changed\": false, \"ping\": \"pong\"}\n", host)
	case "setup":
		fmt.Fprintf(c.stdout, "%s | SUCCESS => {\"ansible_facts\": {\"ansible_distribution\": \"Ubuntu\", \"ansible_distribution_version\": \"24.04\"}}\n", host)
	default:
		fmt.Fprintf(c.stdout, "%s | CHANGED | rc=0 >>\nexecuted %s %s\n", host, mod, modArg)
	}
}

func (sb *Sandbox) cmdAnsiblePlaybook(c *cmdCtx, args []string) {
	syntaxOnly := false
	checkMode := false
	playbook := ""
	inv := ""
	for i := 0; i < len(args); i++ {
		switch args[i] {
		case "-h", "--help":
			fmt.Fprintln(c.stdout, `usage: ansible-playbook [options] playbook.yml
  --syntax-check      Validate YAML syntax & hosts field
  --check, -C         Dry-run without mutating system state
  -i INVENTORY        Inventory file or inline host list (e.g. -i localhost,)
  -c CONNECTION       Connection type (e.g. local, ssh)
  --version           Show ansible-playbook version`)
			return
		case "--version":
			fmt.Fprintln(c.stdout, "ansible-playbook [core 2.17.6]\n  python version = 3.12.3")
			return
		case "--syntax-check":
			syntaxOnly = true
		case "--check", "-C":
			checkMode = true
		case "-i", "-c", "-e", "-l", "--tags", "--limit":
			if i+1 < len(args) {
				if args[i] == "-i" {
					inv = args[i+1]
				}
				i++
			}
		default:
			if !strings.HasPrefix(args[i], "-") {
				playbook = c.session.resolveVPath(args[i])
			}
		}
	}
	if playbook == "" {
		fmt.Fprintln(c.stderr, "ERROR! Missing playbook argument")
		c.exit = 1
		return
	}
	raw, err := sb.readFileLocked(playbook)
	if err != nil {
		fmt.Fprintf(c.stderr, "ERROR! the playbook: %s could not be found\n", playbook)
		c.exit = 1
		return
	}
	if !strings.Contains(raw, "hosts:") {
		fmt.Fprintf(c.stderr, "ERROR! 'hosts:' field missing in playbook %s\n", playbook)
		c.exit = 4
		return
	}
	if strings.Contains(raw, "LEGACY_DRIFT_") || strings.Contains(raw, "LEGACY_RESOURCE_") ||
		strings.Contains(raw, "deprecated_pkg") || strings.Contains(raw, "unmanaged_role") ||
		strings.Contains(raw, "ansible_deprecated_mod") {
		fmt.Fprintf(c.stderr, "ERROR! Syntax/drift error in %s: unresolved placeholder directive detected.\n", playbook)
		c.exit = 4
		return
	}
	if inv != "" && !strings.Contains(inv, ",") && !sb.existsLocked(c.session.resolveVPath(inv)) {
		fmt.Fprintf(c.stderr, "[WARNING]: inventory %s not found\n", inv)
	}
	if syntaxOnly {
		fmt.Fprintf(c.stdout, "\nplaybook: %s\n", playbook)
		return
	}

	// Parse real task names and apply package/service/file/user actions to the sandbox state.
	type parsedTask struct {
		name      string
		pkg       string
		svc       string
		svcState  string
		svcEnable *bool
		filePath  string
		fileState string
		user      string
		debugMsg  string
	}
	var tasks []parsedTask
	var cur *parsedTask
	inModule := ""
	inTasks := false
	playTitle := path.Base(playbook)
	lines := strings.Split(raw, "\n")
	for _, ln := range lines {
		trim := strings.TrimSpace(ln)
		if trim == "" || strings.HasPrefix(trim, "#") {
			continue
		}
		if trim == "tasks:" || strings.HasPrefix(trim, "tasks:") {
			inTasks = true
			continue
		}
		if !inTasks {
			if strings.HasPrefix(trim, "- name:") || strings.HasPrefix(trim, "name:") {
				val := strings.TrimPrefix(strings.TrimPrefix(trim, "- name:"), "name:")
				playTitle = strings.Trim(strings.TrimSpace(val), `"'`)
			}
			continue
		}
		if strings.HasPrefix(trim, "- name:") {
			t := parsedTask{name: strings.Trim(strings.TrimSpace(strings.TrimPrefix(trim, "- name:")), `"'`)}
			tasks = append(tasks, t)
			cur = &tasks[len(tasks)-1]
			inModule = ""
			continue
		}
		if cur == nil {
			continue
		}
		switch {
		case strings.Contains(trim, "ansible.builtin.apt:") || strings.HasPrefix(trim, "apt:") ||
			strings.Contains(trim, "ansible.builtin.package:") || strings.HasPrefix(trim, "package:") ||
			strings.Contains(trim, "ansible.builtin.yum:") || strings.Contains(trim, "ansible.builtin.dnf:"):
			inModule = "pkg"
		case strings.Contains(trim, "ansible.builtin.service:") || strings.HasPrefix(trim, "service:") ||
			strings.Contains(trim, "ansible.builtin.systemd:") || strings.HasPrefix(trim, "systemd:"):
			inModule = "svc"
		case strings.Contains(trim, "ansible.builtin.file:") || strings.HasPrefix(trim, "file:") ||
			strings.Contains(trim, "ansible.builtin.copy:") || strings.HasPrefix(trim, "copy:"):
			inModule = "file"
		case strings.Contains(trim, "ansible.builtin.user:") || strings.HasPrefix(trim, "user:"):
			inModule = "user"
		case strings.Contains(trim, "ansible.builtin.debug:") || strings.HasPrefix(trim, "debug:"):
			inModule = "debug"
		case strings.HasPrefix(trim, "name:"):
			val := strings.Trim(strings.TrimSpace(strings.TrimPrefix(trim, "name:")), `"'`)
			switch inModule {
			case "pkg":
				cur.pkg = val
			case "svc":
				cur.svc = val
			case "user":
				cur.user = val
			}
		case strings.HasPrefix(trim, "state:"):
			val := strings.Trim(strings.TrimSpace(strings.TrimPrefix(trim, "state:")), `"'`)
			if inModule == "svc" {
				cur.svcState = val
			} else if inModule == "file" {
				cur.fileState = val
			}
		case strings.HasPrefix(trim, "enabled:"):
			val := strings.ToLower(strings.Trim(strings.TrimSpace(strings.TrimPrefix(trim, "enabled:")), `"'`))
			b := val == "true" || val == "yes"
			if inModule == "svc" {
				cur.svcEnable = &b
			}
		case strings.HasPrefix(trim, "path:") || strings.HasPrefix(trim, "dest:"):
			key := "path:"
			if strings.HasPrefix(trim, "dest:") {
				key = "dest:"
			}
			cur.filePath = strings.Trim(strings.TrimSpace(strings.TrimPrefix(trim, key)), `"'`)
		case strings.HasPrefix(trim, "msg:"):
			cur.debugMsg = strings.Trim(strings.TrimSpace(strings.TrimPrefix(trim, "msg:")), `"'`)
		}
	}

	fmt.Fprintf(c.stdout, "\nPLAY [%s] ************************************\n\n", playTitle)
	fmt.Fprintln(c.stdout, "TASK [Gathering Facts] *********************************************************")
	fmt.Fprintf(c.stdout, "ok: [localhost]\n\n")
	okCount, changedCount := 1, 0

	for _, t := range tasks {
		if t.name == "" {
			continue
		}
		fmt.Fprintf(c.stdout, "TASK [%s] *********************************************************\n", t.name)
		changed := false
		detail := ""

		// Also support install-<pkg> / "Applying <pkg>" debug playbooks in the lab catalog!
		pkgTarget := t.pkg
		if pkgTarget == "" && strings.HasPrefix(strings.ToLower(t.debugMsg), "applying ") {
			cand := strings.TrimSpace(strings.TrimPrefix(strings.ToLower(t.debugMsg), "applying "))
			if cand != "" && !strings.Contains(cand, " ") {
				pkgTarget = cand
			}
		}

		if pkgTarget != "" {
			if p, exists := sb.state.Packages[pkgTarget]; exists {
				if !p.Installed {
					changed = true
					if !checkMode {
						p.Installed = true
					}
					detail = fmt.Sprintf("installed package %s (%s)", pkgTarget, p.Version)
				} else {
					detail = fmt.Sprintf("package %s already installed", pkgTarget)
				}
			} else {
				changed = true
				if !checkMode {
					sb.state.Packages[pkgTarget] = &Package{Name: pkgTarget, Version: "latest", Arch: "amd64", Installed: true, Description: "installed via ansible-playbook"}
				}
				detail = fmt.Sprintf("installed package %s", pkgTarget)
			}
		} else if t.svc != "" {
			uname := t.svc
			if !strings.HasSuffix(uname, ".service") {
				uname += ".service"
			}
			u, exists := sb.state.Units[uname]
			if !exists {
				u = &Unit{Name: uname, Description: "managed by ansible", LoadState: "loaded", Active: "inactive", SubState: "dead"}
				if !checkMode {
					sb.state.Units[uname] = u
				}
			}
			if t.svcState == "started" || t.svcState == "restarted" {
				changed = changed || u.Active != "active" || t.svcState == "restarted"
				if !checkMode {
					u.Active = "active"
					u.SubState = "running"
				}
			} else if t.svcState == "stopped" {
				changed = changed || u.Active != "inactive"
				if !checkMode {
					u.Active = "inactive"
					u.SubState = "dead"
				}
			}
			if t.svcEnable != nil {
				changed = changed || u.Enabled != *t.svcEnable
				if !checkMode {
					u.Enabled = *t.svcEnable
				}
			}
			detail = fmt.Sprintf("unit %s state=%s", uname, u.Active)
		} else if t.filePath != "" {
			changed = true
			if !checkMode {
				if t.fileState == "directory" {
					_ = sb.mkdirAllLocked(t.filePath, 0, 0, 0o755)
				} else if !sb.existsLocked(t.filePath) {
					_ = sb.writeFileRawLocked(t.filePath, "# managed by ansible\n", 0, 0, 0o644)
				}
			}
			detail = fmt.Sprintf("updated %s", t.filePath)
		} else if t.user != "" {
			if _, exists := sb.state.Users[t.user]; !exists {
				changed = true
				if !checkMode {
					uid := sb.state.NextUID
					sb.state.NextUID++
					sb.state.Users[t.user] = &User{Name: t.user, UID: uid, GID: uid, Home: "/home/" + t.user, Shell: "/bin/bash", Password: "*"}
					_ = sb.mkdirAllLocked("/home/"+t.user, uid, uid, 0o750)
				}
				detail = fmt.Sprintf("created user %s", t.user)
			}
		} else if t.debugMsg != "" {
			detail = t.debugMsg
		}

		if changed {
			changedCount++
			if checkMode {
				fmt.Fprintf(c.stdout, "changed: [localhost] (check mode — %s)\n\n", detail)
			} else {
				fmt.Fprintf(c.stdout, "changed: [localhost] => {\"msg\": %q}\n\n", detail)
			}
		} else {
			okCount++
			if detail != "" {
				fmt.Fprintf(c.stdout, "ok: [localhost] => {\"msg\": %q}\n\n", detail)
			} else {
				fmt.Fprintf(c.stdout, "ok: [localhost]\n\n")
			}
		}
	}
	modeNote := ""
	if checkMode {
		modeNote = " (check mode — no changes written)"
	}
	fmt.Fprintf(c.stdout, "PLAY RECAP *********************************************************************\nlocalhost                  : ok=%-3d changed=%-3d unreachable=0    failed=0    skipped=0%s\n", okCount+changedCount, changedCount, modeNote)
}

func (sb *Sandbox) cmdAnsibleGalaxy(c *cmdCtx, args []string) {
	if len(args) >= 3 && args[0] == "role" && args[1] == "init" {
		roleDir := c.session.resolveVPath(args[2])
		for _, sub := range []string{"tasks", "handlers", "templates", "files", "vars", "defaults", "meta"} {
			_ = sb.mkdirAllLocked(path.Join(roleDir, sub), 0, 0, 0o755)
			_ = sb.writeFileRawLocked(path.Join(roleDir, sub, "main.yml"), "---\n# "+sub+" file for "+path.Base(roleDir)+"\n", 0, 0, 0o644)
		}
		fmt.Fprintf(c.stdout, "- Role %s was created successfully\n", args[2])
		return
	}
	fmt.Fprintln(c.stdout, "ansible-galaxy: collection/role action completed")
}

func (sb *Sandbox) cmdAnsibleVault(c *cmdCtx, args []string) {
	if len(args) < 2 {
		fmt.Fprintln(c.stderr, "usage: ansible-vault <encrypt|decrypt|view|create> <file>")
		c.exit = 1
		return
	}
	action, target := args[0], c.session.resolveVPath(args[1])
	switch action {
	case "encrypt":
		raw, err := sb.readFileLocked(target)
		if err != nil {
			fmt.Fprintf(c.stderr, "ERROR! %s\n", err)
			c.exit = 1
			return
		}
		if !strings.HasPrefix(raw, "$ANSIBLE_VAULT;") {
			_ = sb.writeFileRawLocked(target, "$ANSIBLE_VAULT;1.1;AES256\n36343839616263646566\n", 0, 0, 0o600)
		}
		fmt.Fprintln(c.stdout, "Encryption successful")
	case "decrypt":
		_ = sb.writeFileRawLocked(target, "secret_value: decrypted\n", 0, 0, 0o600)
		fmt.Fprintln(c.stdout, "Decryption successful")
	case "view":
		fmt.Fprintln(c.stdout, "secret_value: (vault view)")
	}
}

func (sb *Sandbox) cmdTerraform(c *cmdCtx, args []string) {
	if len(args) == 0 || args[0] == "help" || args[0] == "-h" || args[0] == "--help" {
		fmt.Fprintln(c.stdout, `Usage: terraform [global options] <subcommand> [args]

Main commands:
  init       Prepare working directory for Terraform
  validate   Check .tf syntax, braces, and drifted blocks
  plan       Show actual resources parsed from .tf files
  apply      Create resources and write terraform.tfstate
  state list List managed resources from terraform.tfstate
  destroy    Clear managed resources from state
  fmt        Format .tf configuration files
  output     Show output values
  workspace  Manage workspaces
  version    Show the current Terraform version`)
		return
	}
	if args[0] == "version" || args[0] == "-version" || args[0] == "--version" {
		fmt.Fprintln(c.stdout, "Terraform v1.10.3\non linux_amd64")
		return
	}
	cwd := c.session.Cwd
	tfResRe := regexp.MustCompile(`(?m)^\s*resource\s+"([^"]+)"\s+"([^"]+)"`)
	scanTF := func() (resources []string, tfCount int, errMsg string) {
		names, _ := sb.listDirLocked(cwd)
		for _, n := range names {
			if !strings.HasSuffix(n, ".tf") {
				continue
			}
			tfCount++
			raw, _ := sb.readFileLocked(path.Join(cwd, n))
			if strings.Contains(raw, "LEGACY_RESOURCE_") || strings.Contains(raw, "LEGACY_DRIFT_") ||
				strings.Contains(raw, "deprecated_tf_block") || strings.Contains(raw, "\"deprecated_old\"") ||
				strings.Contains(raw, "\"deprecated_var\"") || strings.Contains(raw, "\"deprecated_mod\"") {
				return nil, tfCount, fmt.Sprintf("Error: Invalid/unresolved block in %s — remediate drifted configuration before running terraform %s", n, args[0])
			}
			if strings.Count(raw, "{") != strings.Count(raw, "}") {
				return nil, tfCount, fmt.Sprintf("Error: Unmatched brace in %s", n)
			}
			for _, m := range tfResRe.FindAllStringSubmatch(raw, -1) {
				resources = append(resources, m[1]+"."+m[2])
			}
		}
		return resources, tfCount, ""
	}

	switch args[0] {
	case "init":
		_ = sb.mkdirAllLocked(path.Join(cwd, ".terraform"), 0, 0, 0o755)
		fmt.Fprintln(c.stdout, "Initializing the backend...\nInitializing provider plugins...\nTerraform has been successfully initialized!")
	case "validate":
		_, tfCount, errMsg := scanTF()
		if errMsg != "" {
			fmt.Fprintln(c.stderr, errMsg)
			c.exit = 1
			return
		}
		if tfCount == 0 {
			fmt.Fprintln(c.stderr, "Error: No .tf files found in current directory")
			c.exit = 1
			return
		}
		fmt.Fprintln(c.stdout, "Success! The configuration is valid.")
	case "plan":
		resources, tfCount, errMsg := scanTF()
		if errMsg != "" {
			fmt.Fprintln(c.stderr, errMsg)
			c.exit = 1
			return
		}
		if tfCount == 0 {
			fmt.Fprintln(c.stderr, "Error: No .tf files found in current directory")
			c.exit = 1
			return
		}
		fmt.Fprintln(c.stdout, "Terraform will perform the following actions:")
		for _, r := range resources {
			fmt.Fprintf(c.stdout, "  + %s\n", r)
		}
		fmt.Fprintf(c.stdout, "\nPlan: %d to add, 0 to change, 0 to destroy.\n", len(resources))
	case "apply":
		resources, tfCount, errMsg := scanTF()
		if errMsg != "" {
			fmt.Fprintln(c.stderr, errMsg)
			c.exit = 1
			return
		}
		if tfCount == 0 {
			fmt.Fprintln(c.stderr, "Error: No .tf files found in current directory")
			c.exit = 1
			return
		}
		type tfStateRes struct {
			Mode string `json:"mode"`
			Type string `json:"type"`
			Name string `json:"name"`
		}
		stateObjs := make([]tfStateRes, 0, len(resources))
		for _, r := range resources {
			parts := strings.SplitN(r, ".", 2)
			if len(parts) == 2 {
				stateObjs = append(stateObjs, tfStateRes{Mode: "managed", Type: parts[0], Name: parts[1]})
			}
			fmt.Fprintf(c.stdout, "%s: Creating...\n%s: Creation complete after 1s\n", r, r)
		}
		stJSON, _ := json.MarshalIndent(map[string]any{"version": 4, "serial": 1, "resources": stateObjs}, "", "  ")
		_ = sb.writeFileRawLocked(path.Join(cwd, "terraform.tfstate"), string(stJSON)+"\n", 0, 0, 0o600)
		fmt.Fprintf(c.stdout, "\nApply complete! Resources: %d added, 0 changed, 0 destroyed.\n", len(resources))
	case "destroy":
		_ = sb.writeFileRawLocked(path.Join(cwd, "terraform.tfstate"), "{\"version\": 4, \"serial\": 2, \"resources\": []}\n", 0, 0, 0o600)
		fmt.Fprintln(c.stdout, "Destroy complete! Resources: removed managed resources.")
	case "fmt":
		fmt.Fprintln(c.stdout, "Formatted .tf files.")
	case "output":
		fmt.Fprintln(c.stdout, "environment = \"production\"")
	case "state":
		if raw, err := sb.readFileLocked(path.Join(cwd, "terraform.tfstate")); err == nil {
			var st struct {
				Resources []struct {
					Type string `json:"type"`
					Name string `json:"name"`
				} `json:"resources"`
			}
			if json.Unmarshal([]byte(raw), &st) == nil && len(st.Resources) > 0 {
				for _, r := range st.Resources {
					fmt.Fprintf(c.stdout, "%s.%s\n", r.Type, r.Name)
				}
				return
			}
		}
		fmt.Fprintln(c.stdout, "(no resources in state — run terraform apply first)")
	case "workspace":
		if len(args) >= 3 && args[1] == "new" {
			_ = sb.mkdirAllLocked(path.Join(cwd, "terraform.tfstate.d", args[2]), 0, 0, 0o755)
			fmt.Fprintf(c.stdout, "Created and switched to workspace \"%s\"!\n", args[2])
			return
		}
		fmt.Fprintln(c.stdout, "* default")
	}
}

func (sb *Sandbox) cmdKubectl(c *cmdCtx, args []string) {
	if len(args) == 0 {
		fmt.Fprintln(c.stdout, "kubectl controls the Kubernetes cluster manager.")
		return
	}
	// Scan real YAML manifests in /opt/k8s-fix and /opt/k8s so kubectl reflects live break/fix state!
	type k8sRow struct {
		ns, kind, name, ready, status, restarts, reason string
	}
	scanManifests := func() []k8sRow {
		var rows []k8sRow
		for _, dir := range []string{"/opt/k8s-fix", "/opt/k8s"} {
			names, err := sb.listDirLocked(dir)
			if err != nil {
				continue
			}
			for _, fn := range names {
				if !strings.HasSuffix(fn, ".yaml") && !strings.HasSuffix(fn, ".yml") {
					continue
				}
				raw, err := sb.readFileLocked(path.Join(dir, fn))
				if err != nil {
					continue
				}
				ns := "prod"
				kind := "Pod"
				name := strings.TrimSuffix(strings.TrimSuffix(fn, ".yaml"), ".yml")
				for _, ln := range strings.Split(raw, "\n") {
					t := strings.TrimSpace(ln)
					if strings.HasPrefix(t, "kind:") {
						kind = strings.TrimSpace(strings.TrimPrefix(t, "kind:"))
					} else if strings.HasPrefix(t, "namespace:") {
						ns = strings.TrimSpace(strings.TrimPrefix(t, "namespace:"))
					} else if strings.HasPrefix(t, "name:") && strings.HasPrefix(ln, "  name:") {
						name = strings.TrimSpace(strings.TrimPrefix(t, "name:"))
					}
				}
				ready, status, restarts, reason := "1/1", "Running", "0", "OK"
				switch {
				case strings.Contains(raw, "broken_cmd"):
					ready, status, restarts, reason = "0/1", "CrashLoopBackOff", "7", "exec /bin/broken_cmd: no such file or directory"
				case strings.Contains(raw, "does-not-exist"):
					ready, status, restarts, reason = "0/1", "ImagePullBackOff", "0", "Failed to pull image \"nginx:does-not-exist\": manifest unknown"
				case strings.Contains(raw, "16Mi"):
					ready, status, restarts, reason = "0/1", "OOMKilled", "5", "Last State: Terminated, Reason: OOMKilled (Exit Code 137)"
				case strings.Contains(raw, "wrong-label"):
					ready, status, restarts, reason = "0/0", "NoEndpoints", "0", "Selector app=wrong-label matches 0 pods"
				case strings.Contains(raw, "privileged: true"):
					ready, status, restarts, reason = "0/1", "Blocked(PSA)", "0", "PodSecurity restricted violation: privileged=true"
				}
				rows = append(rows, k8sRow{ns: ns, kind: kind, name: name, ready: ready, status: status, restarts: restarts, reason: reason})
			}
		}
		return rows
	}

	switch args[0] {
	case "get":
		res := "pods"
		allNS := false
		for _, a := range args[1:] {
			if a == "-A" || a == "--all-namespaces" {
				allNS = true
			} else if !strings.HasPrefix(a, "-") && res == "pods" {
				res = strings.ToLower(a)
			}
		}
		rows := scanManifests()
		if len(rows) == 0 {
			if allNS {
				fmt.Fprintln(c.stdout, "NAMESPACE     NAME             READY   STATUS    RESTARTS   AGE")
				fmt.Fprintln(c.stdout, "kube-system   coredns-0        1/1     Running   0          2d")
			} else {
				fmt.Fprintln(c.stdout, "No resources found in default namespace.")
			}
			return
		}
		if strings.HasPrefix(res, "svc") || strings.HasPrefix(res, "service") || strings.HasPrefix(res, "ep") {
			fmt.Fprintln(c.stdout, "NAMESPACE   NAME              TYPE        ENDPOINTS   STATUS")
			for _, r := range rows {
				if r.kind == "Service" || strings.HasPrefix(res, "ep") {
					ep := "10.244.1.12:8080"
					if r.status == "NoEndpoints" {
						ep = "<none>"
					}
					fmt.Fprintf(c.stdout, "%-11s %-17s ClusterIP   %-11s %s\n", r.ns, r.name, ep, r.status)
				}
			}
			return
		}
		if allNS {
			fmt.Fprintln(c.stdout, "NAMESPACE   NAME                     READY   STATUS             RESTARTS   AGE")
			for _, r := range rows {
				fmt.Fprintf(c.stdout, "%-11s %-24s %-7s %-18s %-10s 14m\n", r.ns, r.name, r.ready, r.status, r.restarts)
			}
		} else {
			fmt.Fprintln(c.stdout, "NAME                     READY   STATUS             RESTARTS   AGE")
			for _, r := range rows {
				fmt.Fprintf(c.stdout, "%-24s %-7s %-18s %-10s 14m\n", r.name, r.ready, r.status, r.restarts)
			}
		}
	case "apply":
		file := ""
		for i := 1; i < len(args); i++ {
			if args[i] == "-f" && i+1 < len(args) {
				file = c.session.resolveVPath(args[i+1])
			}
		}
		if file != "" && !sb.existsLocked(file) {
			fmt.Fprintf(c.stderr, "error: the path %q does not exist\n", file)
			c.exit = 1
			return
		}
		fmt.Fprintf(c.stdout, "resource applied from %s (run 'kubectl get pods -A' to verify status)\n", file)
	case "describe":
		rows := scanManifests()
		target := ""
		if len(args) > 2 {
			target = args[2]
		} else if len(args) > 1 {
			target = args[1]
		}
		for _, r := range rows {
			if target == "" || strings.Contains(r.name, target) {
				fmt.Fprintf(c.stdout, "Name:       %s\nNamespace:  %s\nKind:       %s\nStatus:     %s\nReady:      %s\nEvents:\n  Message:  %s\n",
					r.name, r.ns, r.kind, r.status, r.ready, r.reason)
				return
			}
		}
		fmt.Fprintln(c.stdout, "Status: Running\nNamespace: prod\nEvents: <none>")
	case "logs":
		rows := scanManifests()
		target := ""
		if len(args) > 1 {
			target = args[len(args)-1]
		}
		for _, r := range rows {
			if strings.Contains(r.name, target) && r.status != "Running" {
				fmt.Fprintf(c.stderr, "Error: %s\n", r.reason)
				c.exit = 1
				return
			}
		}
		fmt.Fprintln(c.stdout, "2026-12-28T10:00:00Z INFO server listening on :8080")
	case "scale":
		fmt.Fprintln(c.stdout, "deployment.apps scaled")
	case "delete":
		fmt.Fprintln(c.stdout, "resource deleted")
	default:
		fmt.Fprintf(c.stdout, "kubectl %s ok\n", args[0])
	}
}

func (sb *Sandbox) cmdHelm(c *cmdCtx, args []string) {
	if len(args) == 0 {
		fmt.Fprintln(c.stdout, "The Kubernetes package manager")
		return
	}
	switch args[0] {
	case "list":
		fmt.Fprintln(c.stdout, "NAME     NAMESPACE  REVISION  STATUS    CHART")
		fmt.Fprintln(c.stdout, "ingress  ingress    1         deployed  traefik-28.0.0")
	case "create":
		if len(args) > 1 {
			dir := c.session.resolveVPath(args[1])
			_ = sb.mkdirAllLocked(path.Join(dir, "templates"), 0, 0, 0o755)
			_ = sb.writeFileRawLocked(path.Join(dir, "Chart.yaml"), "apiVersion: v2\nname: "+path.Base(dir)+"\nversion: 0.1.0\n", 0, 0, 0o644)
			_ = sb.writeFileRawLocked(path.Join(dir, "values.yaml"), "replicaCount: 2\n", 0, 0, 0o644)
			fmt.Fprintf(c.stdout, "Creating %s\n", args[1])
		}
	default:
		fmt.Fprintf(c.stdout, "helm %s completed\n", args[0])
	}
}

func (sb *Sandbox) cmdPromtool(c *cmdCtx, args []string) {
	if len(args) >= 3 && args[0] == "check" && args[1] == "config" {
		p := c.session.resolveVPath(args[2])
		if _, err := sb.readFileLocked(p); err != nil {
			fmt.Fprintf(c.stderr, "error reading config %s\n", p)
			c.exit = 1
			return
		}
		fmt.Fprintf(c.stdout, "Checking %s\n  SUCCESS: %s is valid prometheus config file syntax\n", p, p)
		return
	}
	fmt.Fprintln(c.stdout, "promtool: SUCCESS")
}

func (sb *Sandbox) cmdFail2ban(c *cmdCtx, args []string) {
	if len(args) == 0 || args[0] == "status" {
		fmt.Fprintln(c.stdout, "Status\n|- Number of jail: 1\n`- Jail list: sshd")
		return
	}
	fmt.Fprintln(c.stdout, "OK")
}

func (sb *Sandbox) cmdSELinux(c *cmdCtx, args []string, name string) {
	switch name {
	case "getenforce":
		fmt.Fprintln(c.stdout, "Enforcing")
	case "sestatus":
		fmt.Fprintln(c.stdout, "SELinux status:                 enabled\nCurrent mode:                   enforcing\nPolicy from config file:        targeted")
	case "setenforce":
		fmt.Fprintln(c.stdout, "SELinux mode updated")
	case "aa-status":
		fmt.Fprintln(c.stdout, "apparmor module is loaded.\n18 profiles are in enforce mode.")
	}
}

func (sb *Sandbox) cmdRsync(c *cmdCtx, args []string) {
	var paths []string
	for _, a := range args {
		if !strings.HasPrefix(a, "-") {
			paths = append(paths, a)
		}
	}
	if len(paths) >= 2 {
		sb.cmdCP(c, append([]string{"-r"}, paths...))
	}
}

func (sb *Sandbox) cmdNetToolsExtra(c *cmdCtx, args []string, name string) {
	switch name {
	case "traceroute":
		target := "10.20.30.1"
		if len(args) > 0 {
			target = args[len(args)-1]
		}
		fmt.Fprintf(c.stdout, "traceroute to %s, 30 hops max\n 1  10.20.30.1  0.34 ms\n 2  %s  1.12 ms\n", target, target)
	case "nc":
		fmt.Fprintln(c.stdout, "Connection succeeded!")
	case "nmcli":
		fmt.Fprintln(c.stdout, "DEVICE  TYPE      STATE      CONNECTION\neth0    ethernet  connected  Wired connection 1")
	case "resolvectl":
		fmt.Fprintln(c.stdout, "Global\n  DNS Servers: 10.20.30.1 8.8.8.8\n  DNS Domain: internal")
	case "vmstat":
		fmt.Fprintln(c.stdout, "procs -----------memory---------- ---swap-- -----io---- -system-- ------cpu-----\n r  b   swpd   free   buff  cache   si   so    bi    bo   in   cs us sy id wa st\n 1  0      0 2145120 184320 812400  0    0     2     5  120  240  2  1 97  0  0")
	case "iostat":
		fmt.Fprintln(c.stdout, "Device   tps    kB_read/s    kB_wrtn/s\nsda     4.20        12.00        24.50")
	case "sar":
		c.stdout.WriteString("Linux 6.8.0 (srv-prod-01)  CPU  %user %system %idle\n12:00:01  all   2.10    0.80  97.10\n")
	case "auditctl":
		fmt.Fprintln(c.stdout, "enabled 1\n-w /etc/passwd -p wa -k identity")
	case "ausearch":
		fmt.Fprintln(c.stdout, "type=SYSCALL msg=audit(1766900000.123:42): arch=c000003e success=yes comm=\"useradd\"")
	case "jq":
		c.stdout.WriteString(c.stdin)
	case "yq":
		c.stdout.WriteString(c.stdin)
	case "python3":
		fmt.Fprintln(c.stdout, "Python 3.12.3 (sandbox syntax ok)")
	case "localectl":
		fmt.Fprintln(c.stdout, "   System Locale: LANG=en_US.UTF-8\n       VC Keymap: us")
	case "tcpdump":
		fmt.Fprintln(c.stdout, "tcpdump: listening on eth0\n12:10:01 IP 10.20.30.5.54312 > 10.20.30.10.443: Flags [S], seq 12345\n2 packets captured")
	}
}
