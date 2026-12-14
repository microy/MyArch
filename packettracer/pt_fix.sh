#!/bin/bash
# 1. Create a temporary directory to mock the openers
mkdir -p /tmp/pt_env

# 2. Create "mock" openers that sanitize the environment
echo '#!/bin/bash
unset LD_LIBRARY_PATH
exec /usr/bin/xdg-open "$@"' > /tmp/pt_env/xdg-open

echo '#!/bin/bash
unset LD_LIBRARY_PATH
exec /usr/bin/kde-open "$@"' > /tmp/pt_env/kde-open

# 3. Set execution permissions
chmod +x /tmp/pt_env/xdg-open /tmp/pt_env/kde-open

# 4. Launch Packet Tracer with the hijacked PATH
PATH="/tmp/pt_env:$PATH" /usr/lib/packettracer/packettracer.AppImage --no-sandbox "$@"
