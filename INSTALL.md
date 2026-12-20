# TV+OS 0.1 — Prototype local individuel
Sur Mac ou Linux avec Python 3.12, ouvrez le Terminal dans ce dossier et lancez
```
sh Demarrer.command
```
Internet sert au premier lancement pour installer llama-cpp-python et télécharger Qwen2.5-0.5B-Instruct Q4_K_M (~490 Mo, licence Apache 2.0, https://huggingface.co/Qwen/Qwen2.5-0.5B-Instruct-GGUF). Une compilation peut nécessiter les outils de développement de votre système. Les lancements suivants fonctionnent hors ligne. Ouvrez http://127.0.0.1:8765 si nécessaire. Arrêt par Ctrl+C.
Pour remplacer le modèle, utilisez TVOS_MODEL=/chemin/modele.gguf sh Demarrer.command avec un GGUF conversationnel compatible llama.cpp. Le modèle initial est léger et peut produire des réponses inexactes. Aucun entraînement maison.
Historique et fichiers TXT/MD en clair dans ~/.tvplusos/core.db. Contexte limité aux cinq derniers messages, 4096 tokens, réponse limitée à 420 tokens. Cochez la recherche pour inclure au maximum deux extraits par mots communs. Les documents consultés ne constituent pas une vérification des affirmations.
API locale pour logiciels du même ordinateur, exemple après démarrage
```
curl -H "Authorization: Bearer $(cat ~/.tvplusos/token)" -H 'Content-Type: application/json' -d '{"messages":[{"role":"user","content":"Bonjour"}]}' http://127.0.0.1:8765/v1/chat/completions
```
Le jeton est accessible à toute personne pouvant ouvrir la console locale. Réserver à un poste personnel de confiance. Ne pas exposer le port sur le réseau. Pas de comptes séparés, de connecteurs externes, d’agents ni de déploiement cloud. Aucun fichier utilisateur dans cette archive.
