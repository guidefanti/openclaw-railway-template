#!/bin/bash
set -e

chown -R openclaw:openclaw /data
chmod 700 /data

# Plugins in /data/.openclaw/extensions must be root-owned for OpenClaw's
# security gate (non-bundled plugins blocked if ownership is suspicious).
# This restores root ownership after the recursive chown above.
if [ -d /data/.openclaw/extensions ]; then
  chown -R root:root /data/.openclaw/extensions
fi

if [ ! -d /data/.linuxbrew ]; then
  cp -a /home/linuxbrew/.linuxbrew /data/.linuxbrew
fi

rm -rf /home/linuxbrew/.linuxbrew
ln -sfn /data/.linuxbrew /home/linuxbrew/.linuxbrew

exec gosu openclaw node src/server.js
