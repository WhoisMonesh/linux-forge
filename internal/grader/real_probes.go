package grader

import (
	"fmt"
	"slices"
	"strconv"
	"strings"

	"linux-forge/internal/bank"
)

func shQuote(s string) string {
	return "'" + strings.ReplaceAll(s, "'", "'\"'\"'") + "'"
}

// runRealCheck executes check kinds directly against a real Linux host/container
// via readFile and execCmd, bypassing the in-memory linuxsim state entirely.
func runRealCheck(
	c bank.CheckSpec,
	readFile func(string) (string, error),
	execCmd func(string) (string, string, int),
	pass func(string, string) CheckResult,
	fail func(string, string, string) CheckResult,
) (CheckResult, bool) {
	switch c.Kind {
	case "user_exists":
		out, _, code := execCmd("id -u -- " + shQuote(c.User) + " 2>/dev/null")
		exists := code == 0 && strings.TrimSpace(out) != ""
		if c.Absent {
			if !exists {
				return pass("user removed/absent", "absent"), true
			}
			return fail(fmt.Sprintf("user %q still exists", c.User), "present", "absent"), true
		}
		if !exists {
			return fail(fmt.Sprintf("user %q not found", c.User), "missing", c.User), true
		}
		uidStr := strings.TrimSpace(out)
		uid, _ := strconv.Atoi(uidStr)
		if c.UID > 0 && uid != c.UID {
			return fail(fmt.Sprintf("uid=%d, want %d", uid, c.UID), uidStr, strconv.Itoa(c.UID)), true
		}
		return pass(fmt.Sprintf("user %s exists (uid=%s)", c.User, uidStr), "uid="+uidStr), true

	case "user_group":
		out, _, code := execCmd("id -nG -- " + shQuote(c.User) + " 2>/dev/null")
		if code != 0 {
			return fail(fmt.Sprintf("user %q not found", c.User), "missing", c.Group), true
		}
		groups := strings.Fields(out)
		in := slices.Contains(groups, c.Group)
		if c.Absent {
			if !in {
				return pass("user not in group", strings.Join(groups, ",")), true
			}
			return fail(fmt.Sprintf("user %s is still in group %s", c.User, c.Group), strings.Join(groups, ","), "not "+c.Group), true
		}
		if in {
			return pass(fmt.Sprintf("%s is member of %s", c.User, c.Group), strings.Join(groups, ",")), true
		}
		return fail(fmt.Sprintf("%s not in group %s", c.User, c.Group), strings.Join(groups, ","), c.Group), true

	case "user_shell":
		out, _, code := execCmd("getent passwd -- " + shQuote(c.User) + " 2>/dev/null | cut -d: -f7")
		shell := strings.TrimSpace(out)
		if code != 0 || shell == "" {
			return fail(fmt.Sprintf("user %q not found", c.User), "missing", c.Shell), true
		}
		if shell == c.Shell {
			return pass("shell matched", shell), true
		}
		return fail(fmt.Sprintf("shell=%s, want %s", shell, c.Shell), shell, c.Shell), true

	case "user_locked":
		out, _, code := execCmd("passwd -S -- " + shQuote(c.User) + " 2>/dev/null")
		if code != 0 || strings.TrimSpace(out) == "" {
			return fail(fmt.Sprintf("user %q not found", c.User), "missing", "locked"), true
		}
		fields := strings.Fields(out)
		isLocked := len(fields) >= 2 && (fields[1] == "L" || fields[1] == "LK")
		want := !c.Absent
		if isLocked == want {
			return pass(fmt.Sprintf("locked=%v", isLocked), fmt.Sprintf("%v", isLocked)), true
		}
		return fail(fmt.Sprintf("locked=%v, want %v", isLocked, want), fmt.Sprintf("%v", isLocked), fmt.Sprintf("%v", want)), true

	case "user_maxdays":
		out, _, code := execCmd("awk -F: -v u=" + shQuote(c.User) + " '$1==u {print $5}' /etc/shadow 2>/dev/null")
		val := strings.TrimSpace(out)
		if code != 0 || val == "" {
			return fail("user not found", "missing", c.Equals), true
		}
		if val == strings.TrimSpace(c.Equals) {
			return pass("maxDays="+val, val), true
		}
		return fail(fmt.Sprintf("maxDays=%s, want %s", val, c.Equals), val, c.Equals), true

	case "group_exists":
		out, _, code := execCmd("getent group -- " + shQuote(c.Group) + " 2>/dev/null | cut -d: -f3")
		gid := strings.TrimSpace(out)
		exists := code == 0 && gid != ""
		if c.Absent {
			if !exists {
				return pass("group absent", "absent"), true
			}
			return fail(fmt.Sprintf("group %q still exists", c.Group), "present", "absent"), true
		}
		if !exists {
			return fail(fmt.Sprintf("group %q not found", c.Group), "missing", c.Group), true
		}
		return pass(fmt.Sprintf("group %s exists (gid=%s)", c.Group, gid), "gid="+gid), true

	case "file_exists":
		_, _, code := execCmd("test -e " + shQuote(c.Path))
		exists := code == 0
		if c.Absent {
			if !exists {
				return pass("path absent", "absent"), true
			}
			return fail(fmt.Sprintf("%s still exists", c.Path), "present", "absent"), true
		}
		if !exists {
			return fail(fmt.Sprintf("%s does not exist", c.Path), "missing", c.Path), true
		}
		if c.MinLines > 0 {
			text, err := readFile(c.Path)
			if err != nil {
				return fail(err.Error(), "unreadable", fmt.Sprintf(">= %d lines", c.MinLines)), true
			}
			lines := countLines(text)
			if lines < c.MinLines {
				return fail(fmt.Sprintf("%s has %d lines, need >= %d", c.Path, lines, c.MinLines), strconv.Itoa(lines), fmt.Sprintf(">= %d", c.MinLines)), true
			}
			return pass(fmt.Sprintf("exists (%d lines)", lines), strconv.Itoa(lines)), true
		}
		return pass("exists", c.Path), true

	case "file_mode":
		out, _, code := execCmd("stat -c '%04a' -- " + shQuote(c.Path) + " 2>/dev/null")
		if code != 0 {
			return fail(fmt.Sprintf("%s missing", c.Path), "missing", c.Mode), true
		}
		actual := strings.TrimSpace(out)
		want := c.Mode
		if len(want) == 3 {
			want = "0" + want
		}
		if actual == want {
			return pass("permissions matched ("+actual+")", actual), true
		}
		return fail(fmt.Sprintf("mode=%s, want %s", actual, want), actual, want), true

	case "file_owner":
		out, _, code := execCmd("stat -c '%U:%G' -- " + shQuote(c.Path) + " 2>/dev/null")
		if code != 0 {
			return fail(fmt.Sprintf("%s missing", c.Path), "missing", c.Owner), true
		}
		actual := strings.TrimSpace(out)
		if actual == c.Owner {
			return pass("owner matched ("+actual+")", actual), true
		}
		return fail(fmt.Sprintf("owner=%s, want %s", actual, c.Owner), actual, c.Owner), true

	case "file_executable":
		_, _, code := execCmd("test -x " + shQuote(c.Path))
		if code == 0 {
			return pass("file is executable", "executable"), true
		}
		out, _, sc := execCmd("stat -c '%04a' -- " + shQuote(c.Path) + " 2>/dev/null")
		if sc != 0 {
			return fail(c.Path+" missing", "missing", "executable"), true
		}
		m := strings.TrimSpace(out)
		return fail(fmt.Sprintf("mode=%s is not executable", m), m, "+x"), true

	case "symlink_target":
		out, _, code := execCmd("readlink -- " + shQuote(c.Path) + " 2>/dev/null")
		if code != 0 {
			return fail(fmt.Sprintf("%s is not a symlink", c.Path), "not-link", c.Target), true
		}
		actual := strings.TrimSpace(out)
		if actual == c.Target {
			return pass("symlink target matched", actual), true
		}
		return fail(fmt.Sprintf("target=%s, want %s", actual, c.Target), actual, c.Target), true

	case "acl_contains":
		out, _, code := execCmd("getfacl -cp -- " + shQuote(c.Path) + " 2>/dev/null")
		if code != 0 {
			return fail(fmt.Sprintf("%s missing or ACL unreadable", c.Path), "missing", c.Contains), true
		}
		if strings.Contains(out, c.Contains) {
			return pass("ACL matched: "+c.Contains, c.Contains), true
		}
		return fail(fmt.Sprintf("ACL missing %q on %s", c.Contains, c.Path), strings.TrimSpace(out), c.Contains), true

	case "file_attr":
		out, _, code := execCmd("lsattr -d -- " + shQuote(c.Path) + " 2>/dev/null | awk '{print $1}'")
		if code != 0 {
			return fail(fmt.Sprintf("%s missing", c.Path), "missing", c.Contains), true
		}
		attrs := strings.TrimSpace(out)
		has := strings.Contains(attrs, c.Contains)
		if c.Absent {
			if !has {
				return pass("attr absent", attrs), true
			}
			return fail(fmt.Sprintf("attr %q still set", c.Contains), attrs, "absent"), true
		}
		if has {
			return pass("attr set ("+attrs+")", attrs), true
		}
		return fail(fmt.Sprintf("attr %q not set", c.Contains), attrs, c.Contains), true

	case "service_active":
		out, _, code := execCmd("if command -v systemctl >/dev/null 2>&1 && [ -d /run/systemd/system ]; then systemctl is-active " + shQuote(c.Target) + "; else service " + shQuote(strings.TrimSuffix(c.Target, ".service")) + " status >/dev/null 2>&1 && echo active || echo inactive; fi")
		state := strings.TrimSpace(out)
		if state == "" {
			if code == 0 {
				state = "active"
			} else {
				state = "inactive"
			}
		}
		want := "active"
		if c.Absent {
			want = "inactive"
		}
		if state == want {
			return pass(fmt.Sprintf("%s is %s", c.Target, state), state), true
		}
		return fail(fmt.Sprintf("%s is %s, want %s", c.Target, state, want), state, want), true

	case "service_enabled":
		out, _, code := execCmd("if command -v systemctl >/dev/null 2>&1; then systemctl is-enabled " + shQuote(c.Target) + " 2>/dev/null; else ls /etc/rc*.d/S*" + shQuote(strings.TrimSuffix(c.Target, ".service")) + " >/dev/null 2>&1 && echo enabled || echo disabled; fi")
		enabled := strings.TrimSpace(out) == "enabled" || (code == 0 && strings.TrimSpace(out) == "")
		want := !c.Absent
		if enabled == want {
			return pass(fmt.Sprintf("%s enabled=%v", c.Target, enabled), fmt.Sprintf("%v", enabled)), true
		}
		return fail(fmt.Sprintf("%s enabled=%v, want %v", c.Target, enabled, want), fmt.Sprintf("%v", enabled), fmt.Sprintf("%v", want)), true

	case "service_masked":
		out, _, _ := execCmd("systemctl is-enabled " + shQuote(c.Target) + " 2>/dev/null || readlink /etc/systemd/system/" + shQuote(c.Target) + " 2>/dev/null")
		masked := strings.Contains(out, "masked") || strings.TrimSpace(out) == "/dev/null"
		if masked {
			return pass(c.Target+" is masked", "masked"), true
		}
		return fail(fmt.Sprintf("%s is not masked (%s)", c.Target, strings.TrimSpace(out)), strings.TrimSpace(out), "masked"), true

	case "process_absent":
		_, _, code := execCmd("pgrep -f -- " + shQuote(c.Target) + " >/dev/null 2>&1")
		if code != 0 {
			return pass("process stopped", "absent"), true
		}
		return fail(fmt.Sprintf("process %q still running", c.Target), "running", "absent"), true

	case "ufw_rule":
		out, _, _ := execCmd("ufw status 2>/dev/null || true")
		wantAct := strings.ToUpper(c.Action)
		for _, line := range strings.Split(out, "\n") {
			up := strings.ToUpper(line)
			if strings.Contains(line, c.Target) && (wantAct == "" || strings.Contains(up, wantAct)) {
				return pass("UFW rule: "+strings.TrimSpace(line), strings.TrimSpace(line)), true
			}
		}
		return fail(fmt.Sprintf("missing UFW rule for %s (%s)", c.Target, wantAct), "not found", wantAct+" "+c.Target), true

	case "ufw_enabled":
		out, _, _ := execCmd("ufw status 2>/dev/null || true")
		if strings.Contains(strings.ToLower(out), "status: active") {
			return pass("UFW is active", "active"), true
		}
		return fail("UFW is inactive", "inactive", "active"), true

	case "sysctl_value":
		out, _, code := execCmd("sysctl -n -- " + shQuote(c.Key) + " 2>/dev/null")
		val := strings.TrimSpace(out)
		if code == 0 && val == strings.TrimSpace(c.Equals) {
			return pass(fmt.Sprintf("%s=%s", c.Key, val), val), true
		}
		return fail(fmt.Sprintf("%s=%q, want %q", c.Key, val, c.Equals), val, c.Equals), true

	case "lvm_vg":
		out, _, code := execCmd("vgs --noheadings -o vg_name 2>/dev/null")
		if code == 0 && slices.Contains(strings.Fields(out), c.Target) {
			return pass("VG "+c.Target+" exists", c.Target), true
		}
		return fail(fmt.Sprintf("VG %s not found", c.Target), "missing", c.Target), true

	case "lvm_lv":
		out, _, code := execCmd("lvs --noheadings -o lv_name,lv_path 2>/dev/null")
		if code == 0 && strings.Contains(out, c.Target) {
			return pass("LV "+c.Target+" exists", c.Target), true
		}
		return fail(fmt.Sprintf("LV %s not found", c.Target), "missing", c.Target), true

	case "mount_exists":
		_, _, code := execCmd("mountpoint -q -- " + shQuote(c.Path))
		if code == 0 {
			return pass("mounted on "+c.Path, c.Path), true
		}
		return fail(fmt.Sprintf("nothing mounted on %s", c.Path), "unmounted", c.Path), true

	case "cron_contains":
		user := c.User
		if user == "" {
			user = "root"
		}
		out, _, _ := execCmd("crontab -u " + shQuote(user) + " -l 2>/dev/null || cat /etc/cron.d/* 2>/dev/null || true")
		if strings.Contains(out, c.Contains) {
			return pass("crontab matched", c.Contains), true
		}
		return fail(fmt.Sprintf("crontab for %s missing %q", user, c.Contains), strings.TrimSpace(out), c.Contains), true

	case "package_installed":
		_, _, code := execCmd("dpkg-query -W -f='${Status}' -- " + shQuote(c.Target) + " 2>/dev/null | grep -q 'install ok installed'")
		inst := code == 0
		if c.Absent {
			if !inst {
				return pass("package absent/removed", "absent"), true
			}
			return fail(fmt.Sprintf("package %s is still installed", c.Target), "installed", "absent"), true
		}
		if inst {
			return pass(c.Target+" is installed", "installed"), true
		}
		return fail(fmt.Sprintf("package %s not installed", c.Target), "missing", "installed"), true

	case "container_running":
		out, _, code := execCmd("if command -v docker >/dev/null 2>&1; then docker inspect -f '{{.State.Running}}' " + shQuote(c.Target) + " 2>/dev/null; else echo false; fi")
		running := code == 0 && strings.TrimSpace(out) == "true"
		if c.Absent {
			if !running {
				return pass("container not running", "stopped"), true
			}
			return fail(fmt.Sprintf("container %s still running", c.Target), "running", "stopped"), true
		}
		if running {
			return pass(c.Target+" is running", "running"), true
		}
		return fail(fmt.Sprintf("container %s not running", c.Target), "stopped", "running"), true

	case "tcp_listen":
		if c.Port <= 0 {
			return fail("tcp_listen check missing port", "", ""), true
		}
		out, _, code := execCmd(fmt.Sprintf("ss -tlnH sport = :%d 2>/dev/null || netstat -tln 2>/dev/null | grep -E ':%d\\s'", c.Port, c.Port))
		listening := code == 0 && strings.TrimSpace(out) != ""
		if c.Absent {
			if !listening {
				return pass(fmt.Sprintf("port %d not listening", c.Port), "closed"), true
			}
			return fail(fmt.Sprintf("port %d still listening", c.Port), "open", "closed"), true
		}
		if listening {
			return pass(fmt.Sprintf("port %d listening", c.Port), strconv.Itoa(c.Port)), true
		}
		return fail(fmt.Sprintf("port %d is not listening", c.Port), "closed", strconv.Itoa(c.Port)), true
	}
	_ = readFile
	return CheckResult{}, false
}
