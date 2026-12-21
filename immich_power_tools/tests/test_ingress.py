"""Run with python3 immich_power_tools/tests/test_ingress.py (requires nginx)."""
import http.client
import json
from pathlib import Path
import shutil
import socket
import subprocess
import tempfile
import threading
import time
import unittest
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

PREFIX = "/api/hassio_ingress/test-token"
MEDIA = "/api/immich-proxy/asset"
ASSET = {
    "url": f"{MEDIA}/thumbnail/id",
    "previewUrl": f"{MEDIA}/thumbnail/id?size=preview",
    "videoURL": f"{MEDIA}/video/id",
    "downloadUrl": f"{MEDIA}/video/id",
    "description": f"{MEDIA}/thumbnail/id",
}
THINKING = {"type": "thinking", "text": "/api"}
FIND = {"type": "result", "assets": [ASSET, ASSET]}
TILE = "https://tile.openstreetmap.org/2/0/0.png"
SCRIPT = f'const api="/api/assets/geo-heatmap", tile="{TILE}";' + "const single='/api/assets/geo-heatmap', template=`/api/assets/geo-heatmap`;"
CSS = "url(/_next/static/media/marker.png)"


class Upstream(BaseHTTPRequestHandler):
    def respond(self, status, content_type, data):
        body = data.encode() if isinstance(data, str) else data
        self.send_response(status)
        self.send_header("Content-Type", content_type)
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def do_GET(self):
        if self.path.startswith("/api/settings/kv/"):
            self.respond(404, "application/json", '{"message":"Setting not found"}')
        elif self.path == "/api/assets/geo-heatmap":
            self.respond(200, "application/json", "[[4.2,50.1]]")
        elif self.path == "/_next/static/map.js":
            self.respond(200, "text/javascript", SCRIPT)
        elif self.path == "/_next/static/map.css":
            self.respond(200, "text/css", CSS)
        elif self.path.startswith(MEDIA):
            self.respond(200, "image/png", b"test-image")
        else:
            self.respond(200, "application/json", json.dumps(ASSET))

    def do_POST(self):
        self.rfile.read(int(self.headers.get("Content-Length", "0")))
        data = "\n".join(json.dumps(x, separators=(",", ":")) for x in (THINKING, FIND)) + "\n"
        self.respond(200, "application/x-ndjson", data)


@unittest.skipUnless(shutil.which("nginx"), "requires nginx with http_sub_module")
class IngressTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        server = ThreadingHTTPServer(("127.0.0.1", 0), Upstream)
        cls.addClassCleanup(server.server_close)
        threading.Thread(target=server.serve_forever, daemon=True).start()
        cls.addClassCleanup(server.shutdown)
        cls.direct = server.server_port
        with socket.socket() as sock:
            sock.bind(("127.0.0.1", 0))
            cls.port = sock.getsockname()[1]
        temp = tempfile.TemporaryDirectory()
        cls.addClassCleanup(temp.cleanup)
        conf = (Path(__file__).resolve().parents[1] /
                "rootfs/etc/nginx/servers/ingress.conf").read_text()
        # Simulate Supervisor stripping the ingress prefix before forwarding.
        conf = (conf.replace("%%interface%%", "127.0.0.1")
                .replace("%%port%%", str(cls.port))
                .replace("%%ingress_entry%%", PREFIX)
                .replace("127.0.0.1:3000", f"127.0.0.1:{cls.direct}")
                .replace("172.30.32.2", "127.0.0.1"))
        path = Path(temp.name) / "nginx.conf"
        path.write_text(
            "daemon off;\nerror_log stderr;\npid nginx.pid;\nevents {}\n"
            "http { access_log off; map $http_upgrade $connection_upgrade { default upgrade; '' close; }\n"
            + conf + "\n}\n"
        )
        cmd = ["nginx", "-p", temp.name + "/", "-c", str(path)]
        subprocess.run(cmd + ["-t"], check=True)
        proc = subprocess.Popen(cmd)
        cls.addClassCleanup(proc.wait, timeout=5)
        cls.addClassCleanup(proc.terminate)
        for _ in range(50):
            try:
                with socket.create_connection(("127.0.0.1", cls.port), timeout=0.1):
                    return
            except OSError:
                time.sleep(0.1)
        raise RuntimeError("nginx failed to start")

    def request(self, path, method="GET", direct=False):
        conn = http.client.HTTPConnection("127.0.0.1", self.direct if direct else self.port, timeout=5)
        try:
            conn.request(method, path, body=b"{}" if method == "POST" else None)
            resp = conn.getresponse()
            return resp.status, resp.read()
        finally:
            conn.close()

    def test_find_urls(self):
        status, body = self.request("/api/find/search", "POST")
        self.assertEqual(status, 200)
        thinking, result = map(json.loads, body.splitlines())
        self.assertEqual(thinking, THINKING)
        for asset in result["assets"]:
            self.assertEqual(asset["description"], ASSET["description"])
            for field in ("url", "previewUrl", "videoURL", "downloadUrl"):
                self.assertEqual(asset[field], PREFIX + ASSET[field])
                self.assertEqual(self.request(asset[field][len(PREFIX):]), (200, b"test-image"))
        _, direct = self.request("/api/find/search", "POST", direct=True)
        self.assertEqual(json.loads(direct.splitlines()[1]), FIND)

    def test_other_json_and_settings_unchanged(self):
        self.assertEqual(json.loads(self.request("/api/other")[1]), ASSET)
        for key in ("workflow_api_key", "import_api_key"):
            self.assertEqual(self.request(f"/api/settings/kv/{key}"),
                             (404, b'{"message":"Setting not found"}'))
        self.assertEqual(self.request("/api/assets/geo-heatmap"), (200, b"[[4.2,50.1]]"))

    def test_map_resources(self):
        self.assertEqual(self.request("/_next/static/map.js")[1].decode(),
                         SCRIPT.replace("/api/assets", PREFIX + "/api/assets"))
        self.assertEqual(self.request("/_next/static/map.css")[1].decode(),
                         CSS.replace("/_next/", PREFIX + "/_next/"))


if __name__ == "__main__":
    unittest.main()
