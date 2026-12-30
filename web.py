import html
import os
import subprocess
from http.server import BaseHTTPRequestHandler, HTTPServer
from urllib.parse import parse_qs

DOSSIER = os.path.dirname(os.path.abspath(__file__))
COMPILATEUR = os.path.join(DOSSIER, "compilateur")

PAGE = """<!DOCTYPE html>
<html lang="fr">
<head><meta charset="utf-8"><title>Mini-compilateur</title></head>
<body style="max-width:800px;margin:20px auto;font-family:sans-serif">
<h1>Mini-compilateur - Groupe 22</h1>
<form method="post">
<textarea name="code" rows="18" style="width:100%">{code}</textarea>
<p><button name="action" value="verifier">Vérifier</button>
<button name="action" value="tokens">Voir les tokens</button></p>
</form>
<h2>Résultat</h2>
<pre>{resultat}</pre>
</body>
</html>"""


class Serveur(BaseHTTPRequestHandler):
    def afficher(self, code="", resultat=""):
        page = PAGE.format(code=html.escape(code), resultat=html.escape(resultat))
        self.send_response(200)
        self.send_header("Content-Type", "text/html; charset=utf-8")
        self.end_headers()
        self.wfile.write(page.encode())

    def do_GET(self):
        self.afficher()

    def do_POST(self):
        taille = int(self.headers.get("Content-Length", 0))
        champs = parse_qs(self.rfile.read(taille).decode())
        code = champs.get("code", [""])[0]
        options = ["-t"] if champs.get("action") == ["tokens"] else []
        reponse = subprocess.run([COMPILATEUR] + options, input=code.encode(),
                                 capture_output=True, timeout=5)
        self.afficher(code, reponse.stdout.decode(errors="replace"))


print("Ouvre http://localhost:8000  (Ctrl+C pour arrêter)")
HTTPServer(("127.0.0.1", 8000), Serveur).serve_forever()