# ATLAS

Socle de lancement générique de campagnes de tests automatisés : chaque outil de test vit dans son propre conteneur, et une campagne, quel que soit l'outil, se lance par la même commande `docker compose up`.

Prototype conçu en 2020-2021 pour une activité de qualification logicielle, puis remis à jour et nettoyé en 2026 avant publication.

## Principe

L'orchestrateur (Jenkins) ignore tout de l'outil employé. Le job assemble deux dépôts, celui de l'outil conteneurisé et celui des scripts de test, lance la campagne, publie le rapport JUnit puis détruit la plateforme. Changer d'outil revient à changer de dépôt, sans toucher au job.

![Architecture d'exécution](doc/archi.png)

Le détail de l'architecture, côté poste de développement comme côté exécution, se trouve dans [doc/atlas.md](doc/atlas.md).

## Contenu

| Répertoire | Rôle |
|---|---|
| `docker/pytest` | Tests Python, rapport JUnit natif |
| `docker/robotframework` | Tests d'acceptation Robot Framework, avec SSHLibrary |
| `docker/postman` | Collections Postman exécutées par Newman |
| `docker/soapui` | Projets SoapUI (REST et SOAP) |
| `docker/docker_jmeter` | Tirs de charge JMeter, avec dimensionnement de la JVM à la volée |
| `docker/ansible` | Préparation des environnements de test |
| `docker/mkdocs` | Publication de la documentation de test |
| `docker/docker_jenkins` | Jenkins et son démon Docker dédié |
| `jenkins/Jenkinsfile` | Job générique de lancement de campagne |

## Lancer une campagne en local

```sh
cd docker/pytest
docker compose up --build
# rapport : docker/pytest/results/junit_report.xml
docker compose down
```

Un des tests d'exemple échoue volontairement, pour vérifier que les échecs remontent bien dans le rapport.

## Sécurité

- Aucun secret dans le dépôt : le job référence ses credentials Jenkins par leur identifiant (`GIT_CREDENTIALS`), Ansible s'authentifie par clé SSH montée en lecture seule, et le `.gitignore` écarte clés et fichiers `.env`.
- Les images reposent sur des versions figées et s'exécutent sous un utilisateur non privilégié, sauf Jenkins et Docker-in-Docker, qui demandent des droits étendus et sont réservés à un poste de labo.
- Les ports exposés (Jenkins, MkDocs) n'écoutent que sur `127.0.0.1`.
- L'intégration continue vérifie les Dockerfiles avec Hadolint et la syntaxe des fichiers Compose.

## Limites connues

- L'envoi des résultats vers ALM, assuré en 2020 par un plugin Jenkins, n'est pas repris ; il passerait aujourd'hui par l'API REST d'ALM (voir [doc/atlas.md](doc/atlas.md#publication-vers-alm)).
- L'arborescence reste propre à chaque outil ; l'objectif initial d'un archétype commun à tous les projets de test n'a pas été atteint.

## Licence

Distribué sous licence MIT : voir [LICENSE](LICENSE).
