#!/usr/bin/env python3

import json
import os
import sys
from datetime import datetime

DATA_FILE = os.path.join(os.path.dirname(__file__), "data.json")


def load_data():
    if not os.path.exists(DATA_FILE):
        return {"transactions": []}
    with open(DATA_FILE, "r") as f:
        return json.load(f)


def save_data(data):
    with open(DATA_FILE, "w") as f:
        json.dump(data, f, indent=2, ensure_ascii=False)


def add_transaction(type_, description, amount, category=None):
    data = load_data()
    transaction = {
        "id": len(data["transactions"]) + 1,
        "type": type_,
        "description": description,
        "amount": round(float(amount), 2),
        "category": category or "Général",
        "date": datetime.now().strftime("%Y-%m-%d %H:%M"),
    }
    data["transactions"].append(transaction)
    save_data(data)
    sign = "+" if type_ == "entrée" else "-"
    print(f"\n✓ {type_.capitalize()} ajoutée : {sign}{amount:.2f}€ — {description}")


def list_transactions(filter_type=None, limit=20):
    data = load_data()
    transactions = data["transactions"]
    if filter_type:
        transactions = [t for t in transactions if t["type"] == filter_type]
    if not transactions:
        print("\nAucune transaction trouvée.")
        return
    transactions = transactions[-limit:]
    print(f"\n{'ID':<5} {'Date':<17} {'Type':<10} {'Catégorie':<15} {'Description':<25} {'Montant':>10}")
    print("-" * 85)
    for t in transactions:
        sign = "+" if t["type"] == "entrée" else "-"
        color = "\033[32m" if t["type"] == "entrée" else "\033[31m"
        reset = "\033[0m"
        print(
            f"{t['id']:<5} {t['date']:<17} {t['type']:<10} {t['category']:<15} "
            f"{t['description']:<25} {color}{sign}{t['amount']:>8.2f}€{reset}"
        )


def show_balance():
    data = load_data()
    transactions = data["transactions"]
    if not transactions:
        print("\nAucune transaction enregistrée.")
        return

    total_entrees = sum(t["amount"] for t in transactions if t["type"] == "entrée")
    total_depenses = sum(t["amount"] for t in transactions if t["type"] == "dépense")
    solde = total_entrees - total_depenses

    categories = {}
    for t in transactions:
        if t["type"] == "dépense":
            cat = t["category"]
            categories[cat] = categories.get(cat, 0) + t["amount"]

    print("\n" + "=" * 40)
    print("         RÉSUMÉ FINANCIER")
    print("=" * 40)
    print(f"  Entrées totales  : \033[32m+{total_entrees:>10.2f}€\033[0m")
    print(f"  Dépenses totales : \033[31m-{total_depenses:>10.2f}€\033[0m")
    print("-" * 40)
    color = "\033[32m" if solde >= 0 else "\033[31m"
    sign = "+" if solde >= 0 else ""
    print(f"  Solde            : {color}{sign}{solde:>10.2f}€\033[0m")
    print("=" * 40)

    if categories:
        print("\n  Dépenses par catégorie :")
        for cat, total in sorted(categories.items(), key=lambda x: x[1], reverse=True):
            print(f"    {cat:<20} \033[31m-{total:>8.2f}€\033[0m")
    print()


def delete_transaction(tid):
    data = load_data()
    original = len(data["transactions"])
    data["transactions"] = [t for t in data["transactions"] if t["id"] != tid]
    if len(data["transactions"]) < original:
        save_data(data)
        print(f"\n✓ Transaction #{tid} supprimée.")
    else:
        print(f"\n✗ Transaction #{tid} introuvable.")


def print_help():
    print("""
Usage: finance.py <commande> [options]

Commandes :
  entrée <description> <montant> [catégorie]   Ajouter une entrée d'argent
  dépense <description> <montant> [catégorie]  Ajouter une dépense
  liste [entrée|dépense]                       Lister les transactions
  solde                                        Afficher le solde et résumé
  supprimer <id>                               Supprimer une transaction
  aide                                         Afficher cette aide

Exemples :
  finance.py entrée "Salaire" 2500 Salaire
  finance.py dépense "Loyer" 800 Logement
  finance.py dépense "Courses" 45.50 Alimentation
  finance.py liste
  finance.py liste dépense
  finance.py solde
  finance.py supprimer 3
""")


def main():
    if len(sys.argv) < 2:
        print_help()
        return

    cmd = sys.argv[1].lower()

    if cmd in ("entrée", "entree", "revenu"):
        if len(sys.argv) < 4:
            print("Usage: finance.py entrée <description> <montant> [catégorie]")
            sys.exit(1)
        desc = sys.argv[2]
        try:
            amount = float(sys.argv[3])
        except ValueError:
            print("Erreur : le montant doit être un nombre.")
            sys.exit(1)
        category = sys.argv[4] if len(sys.argv) > 4 else "Revenu"
        add_transaction("entrée", desc, amount, category)

    elif cmd in ("dépense", "depense"):
        if len(sys.argv) < 4:
            print("Usage: finance.py dépense <description> <montant> [catégorie]")
            sys.exit(1)
        desc = sys.argv[2]
        try:
            amount = float(sys.argv[3])
        except ValueError:
            print("Erreur : le montant doit être un nombre.")
            sys.exit(1)
        category = sys.argv[4] if len(sys.argv) > 4 else "Général"
        add_transaction("dépense", desc, amount, category)

    elif cmd == "liste":
        filter_type = sys.argv[2] if len(sys.argv) > 2 else None
        list_transactions(filter_type)

    elif cmd == "solde":
        show_balance()

    elif cmd == "supprimer":
        if len(sys.argv) < 3:
            print("Usage: finance.py supprimer <id>")
            sys.exit(1)
        try:
            tid = int(sys.argv[2])
        except ValueError:
            print("Erreur : l'ID doit être un entier.")
            sys.exit(1)
        delete_transaction(tid)

    elif cmd in ("aide", "help", "--help", "-h"):
        print_help()

    else:
        print(f"Commande inconnue : '{cmd}'")
        print_help()
        sys.exit(1)


if __name__ == "__main__":
    main()
