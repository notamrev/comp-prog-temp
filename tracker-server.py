#!/usr/bin/env python3
"""Tiny local server for cp_dashboard.html.

Serves this folder over HTTP, accepts POST /api/save?target=cp with a JSON
body (writes it to cp-progress.json alongside this script), and opens the
dashboard in the default browser itself via the stdlib webbrowser module —
so this works unchanged on macOS, Linux, and Windows without any OS-specific
open/xdg-open/start call from the calling shell.
"""
import http.server
import json
import os
import threading
import urllib.parse
import webbrowser

PORT = 8787
REPO_DIR = os.path.dirname(os.path.abspath(__file__))
DATA_FILE = os.path.join(REPO_DIR, "cp-progress.json")


class Handler(http.server.SimpleHTTPRequestHandler):
    def do_POST(self):
        parsed = urllib.parse.urlparse(self.path)
        if parsed.path != "/api/save" or urllib.parse.parse_qs(parsed.query).get("target", ["cp"])[0] != "cp":
            self.send_response(404)
            self.end_headers()
            return
        length = int(self.headers.get("Content-Length", 0))
        body = self.rfile.read(length)
        try:
            json.loads(body)
        except json.JSONDecodeError:
            self.send_response(400)
            self.end_headers()
            return
        with open(DATA_FILE, "wb") as f:
            f.write(body)
        self.send_response(204)
        self.end_headers()

    def log_message(self, format, *args):
        pass


if __name__ == "__main__":
    os.chdir(REPO_DIR)
    try:
        httpd = http.server.ThreadingHTTPServer(("127.0.0.1", PORT), Handler)
    except OSError:
        print(f"Port {PORT} already in use — tracker-server.py is probably already running.")
        raise SystemExit(0)
    threading.Timer(0.5, lambda: webbrowser.open(f"http://localhost:{PORT}/cp_dashboard.html")).start()
    print(f"Serving {REPO_DIR} on http://localhost:{PORT}")
    httpd.serve_forever()
