# pi agent sandbox - run with just:  firejail pi
#
private ${HOME}/repository

# Keep the Wayland compositor socket reachable (adjust if $WAYLAND_DISPLAY differs,
# e.g. wayland-0; check with: echo $WAYLAND_DISPLAY).
whitelist /run/user/1000/wayland-1

# Do not blacklist the runtime dir's default-excluded entries.
writable-run-user
