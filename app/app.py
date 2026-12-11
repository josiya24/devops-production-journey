from http.server import BaseHTTPRequestHandler, HTTPServer
import json
import socket

HOST = "127.0.0.1"
PORT = 8000

class AppHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/health":
            self.send_response(200)
            self.send_header("Content-Type", "application/json")
            self.end_headers()
            response = {
                "status": "healthy",
                "service": "devops-target-app",
                "host": socket.gethostname()
            }
            self.wfile.write(json.dumps(response).encode("utf-8"))
        else:
            self.send_response(200)
            self.send_header("Content-Type", "application/json")
            self.end_headers()
            response = {
                "message": "Welcome to DevOps Production Journey",
                "stage": "Stage 1 - Application & Firewall Ready",
                "endpoint": self.path
            }
            self.wfile.write(json.dumps(response).encode("utf-8"))

if __name__ == "__main__":
    server = HTTPServer((HOST, PORT), AppHandler)
    print(f"Server running on http://{HOST}:{PORT}")
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        print("\nShutting down server...")
        server.server_close()
