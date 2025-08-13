### TodoList Spring Boot (H2, JPA, Thymeleaf, REST)

Application simple: 2 entités `User` et `Task` (relation n:1), données initiales en H2, pages HTML et API REST CRUD.

### Prérequis
- Java JDK 17 ou 21 installé (JAVA_HOME/Path configuré).
- Maven non requis (wrapper inclus).

### Lancement rapide
Ouvrir un terminal dans ce dossier (celui qui contient `pom.xml`).

- Windows (PowerShell):
```powershell
./mvnw.cmd spring-boot:run
```

- macOS / Linux:
```bash
chmod +x mvnw
./mvnw spring-boot:run
```

Serveur: `http://localhost:8080`

### URLs à tester
- Pages HTML: `/tasks`, `/tasks/{id}`, `/users`, `/users/{id}`
- API REST: `/api/tasks`, `/api/tasks/{id}`, `/api/users`, `/api/users/{id}`
- Console H2: `/h2`
  - JDBC: `jdbc:h2:mem:todo`
  - user: `sa`, mot de passe: vide

### Données initiales (H2)
Le fichier `src/main/resources/data.sql` insère des utilisateurs et tâches au démarrage.

### Construire le JAR (optionnel)
- macOS/Linux/Windows avec wrapper:
```bash
./mvnw -DskipTests package
```
Puis:
```bash
java -jar target/todo-0.0.1-SNAPSHOT.jar
```

### Problèmes fréquents
- « Java not found »: vérifiez que Java est installé et accessible dans le PATH (ou définissez `JAVA_HOME`).
- Si le téléchargement du wrapper Maven échoue (proxy/réseau), relancez la commande ou utilisez Maven installé globalement: `mvn spring-boot:run`.


