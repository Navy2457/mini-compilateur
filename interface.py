import os
import subprocess
import tkinter as tk
from tkinter import filedialog, messagebox

DOSSIER = os.path.dirname(os.path.abspath(__file__))
COMPILATEUR = os.path.join(DOSSIER, "compilateur")


def lancer(options):
    if not os.path.exists(COMPILATEUR):
        messagebox.showerror("Erreur", "Lance d'abord la commande make.")
        return
    code = zone_code.get("1.0", "end")
    reponse = subprocess.run([COMPILATEUR] + options, input=code.encode(),
                             capture_output=True, timeout=5)
    zone_resultat.delete("1.0", "end")
    zone_resultat.insert("end", reponse.stdout.decode(errors="replace"))


def ouvrir():
    chemin = filedialog.askopenfilename(initialdir=os.path.join(DOSSIER, "tests"),
                                        filetypes=[("Algorithmes", "*.algo")])
    if chemin:
        with open(chemin, encoding="utf-8") as fichier:
            zone_code.delete("1.0", "end")
            zone_code.insert("end", fichier.read())


fenetre = tk.Tk()
fenetre.title("Mini-compilateur - Groupe 22")

tk.Label(fenetre, text="Algorithme").pack(anchor="w", padx=10)
zone_code = tk.Text(fenetre, width=80, height=18, font=("Courier", 12), undo=True)
zone_code.pack(fill="both", expand=True, padx=10)

boutons = tk.Frame(fenetre)
boutons.pack(pady=8)
tk.Button(boutons, text="Ouvrir", command=ouvrir).pack(side="left", padx=5)
tk.Button(boutons, text="Vérifier", command=lambda: lancer([])).pack(side="left", padx=5)
tk.Button(boutons, text="Voir les tokens", command=lambda: lancer(["-t"])).pack(side="left", padx=5)

tk.Label(fenetre, text="Résultat").pack(anchor="w", padx=10)
zone_resultat = tk.Text(fenetre, width=80, height=12, font=("Courier", 12))
zone_resultat.pack(fill="both", expand=True, padx=10, pady=(0, 10))

fenetre.mainloop()