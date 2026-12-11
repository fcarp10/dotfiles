# pi agent sandbox - run with just:  firejail pi
quiet
include globals.local

# Hardening (mirrors llm-agent-common.profile, minus `blacklist ${RUNUSER}`;
# the home whitelist below already masks /run/user/$UID with a tmpfs).
include allow-bin-sh.inc
include allow-common-devel.inc
include allow-ssh.inc

# Must precede disable-common/disable-programs, which blacklist ~/.pi.
noblacklist ${HOME}/.pi
noblacklist ${HOME}/.agents

include disable-common.inc
include disable-proc.inc
include disable-programs.inc
include disable-x11.inc
include disable-xdg.inc

# No SSH agent, intentionally not whitelisted.
# whitelist ${RUNUSER}/openssh_agent
include whitelist-run-common.inc
include whitelist-var-common.inc

caps.drop all
ipc-namespace
machine-id
netfilter
no3d
nodvd
nogroups
noinput
nonewprivs
noprinters
noroot
nosound
notv
nou2f
novideo
protocol unix,inet,inet6,netlink
seccomp
seccomp.block-secondary
disable-mnt
private-dev
private-etc @network,@tls-ca
private-tmp
dbus-user none
dbus-system none
env NO_BROWSER=true
restrict-namespaces

# Home: fresh tmpfs with only these paths bind-mounted from the real home.
whitelist ${HOME}/.pi
whitelist ${HOME}/repository

# Keep the agent from editing dotfiles
read-only ${HOME}/repository/home/dotfiles

# Keep the Wayland compositor socket reachable (adjust if $WAYLAND_DISPLAY differs,
# e.g. wayland-0; check with: echo $WAYLAND_DISPLAY).
whitelist /run/user/1000/wayland-1

# Do not blacklist the runtime dir's default-excluded entries.
writable-run-user
