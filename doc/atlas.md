# ATLAS

## Schéma d'architecture

### Pour le dév et le build

![Architecture Dev ATLAS](archi_dev.png)

### Pour le run

![Architecture ATLAS](archi.png)

## Job générique de lancement d'une campagne

Le job masque la technologie de test, la configuration du lancement et le contenu du projet automatisé. Ces éléments sont portés par le fichier `docker-compose.yml` et par une arborescence imposée.

Le job récupère, dans cet ordre :

* la plateforme d'exécution, ici Docker ;
* l'outil de test, dans la version souhaitée ;
* le projet d'automatisation, avec ses scripts et ses données de test.

La campagne se lance par une seule commande, `docker compose up`. En fin d'exécution, `docker compose down` détruit la plateforme ; seuls les rapports sont conservés par l'orchestrateur, qui les transmet ensuite au référentiel de test.

Le job est décrit dans [jenkins/Jenkinsfile](../jenkins/Jenkinsfile). Les paramètres du référentiel de test y sont variabilisés, ce qui permet aussi de déclencher une campagne par l'API Jenkins.

## Publication vers ALM

L'envoi des résultats vers ALM passe par le plugin [Application Automation Tools](https://plugins.jenkins.io/hp-application-automation-tools-plugin/). Il ne lit que des rapports JUnit présents dans l'espace de travail du build, d'où l'archivage préalable des résultats. Cette étape est désactivée par défaut (paramètre `PUBLISH_ALM`).
