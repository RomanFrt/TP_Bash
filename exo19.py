import os



# valeur des varaiables d'environnement
# PRIXHT = 50
# QUANTITE = 3


try:
    
    prix_ht = float(os.getenv("PRIXHT"))
    quantite = float(os.getenv("QUANTITE"))
    tva = float(os.getenv("TVA"))

    
    resultat = prix_ht * tva / 100 * quantite
    
    print(resultat)

    
    os.environ["TOTALTTC"] = str(resultat)

    #print(f"Dans Python, TOTALTTC vaut : {os.environ['TOTALTTC']}")

except TypeError:
    print("Erreur : Une des variables (PRIXHT, QUANTITE, TVA) n'est pas définie.")
except ValueError:
    print("Erreur : Les variables doivent contenir des nombres.")
    
    
    