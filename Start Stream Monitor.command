#!/bin/bash
# Double-click this file to launch the Stream Monitor on a local server.
# It serves the folder over http://localhost:8000 (which fixes YouTube error 153
# and enables colour capture) and opens your browser automatically.

cd "$(dirname "$0")" || exit 1
PORT=8000

# If something is already on the port, bump it until we find a free one.
while lsof -i :"$PORT" >/dev/null 2>&1; do
  PORT=$((PORT+1))
done

echo "Serving this folder at http://localhost:$PORT"
echo "Leave this window open while you use the monitor. Close it (or press Ctrl+C) to stop."

# Open the browser after a short delay, then start the server in the foreground.
( sleep 1; open "http://localhost:$PORT/index.html" ) &
python3 -m http.server "$PORT"
