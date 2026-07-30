# Guide pratique : Recherche efficace avec `rg` dans un projet Java WAR + Tomcat

```bash
#tu es dans ton projet: 
    cd /home/dev/projets/mon-application

#tu lances 
    rg "UserService"
```

Exemple : rg va chercher dans :
```
/home/dev/projets/mon-application/
├── src/
├── target/
├── pom.xml
├── README.md
└── tous les sous-dossiers...

```
## 1. Introduction

`rg` (**ripgrep**) est un outil de recherche rapide dans les fichiers.
Il est souvent utilisé par les développeurs Java pour naviguer dans de gros projets contenant :

* du code source Java (`.java`)
* des fichiers de configuration (`.xml`, `.properties`, `.yml`)
* des fichiers JSP (`.jsp`)
* des logs Tomcat (`.log`)
* des fichiers générés (`target/`, `WEB-INF/classes/`)

Installation :

```bash
# Ubuntu / Debian
sudo apt install ripgrep

# Mac
brew install ripgrep

# Vérification
rg --version
```

---

# 2. Structure classique d'un projet WAR

Exemple :

```
mon-application/
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/company/app/
│       │       ├── controller/
│       │       ├── service/
│       │       └── repository/
│       │
│       ├── resources/
│       │   ├── application.properties
│       │   └── log4j.xml
│       │
│       └── webapp/
│           ├── WEB-INF/
│           │   └── web.xml
│           └── pages/
│               └── home.jsp
│
└── target/
    └── mon-application.war
```

---

# 3. Recherche simple

## Trouver une classe Java

```bash
rg "class UserController"
```

Résultat :

```
src/main/java/com/company/app/controller/UserController.java

public class UserController {
```

---

## Trouver une méthode

Exemple :

```bash
rg "authenticate"
```

Recherche :

```java
public boolean authenticate(String username, String password)
```

---

# 4. Recherche dans les fichiers Java uniquement

Chercher un appel à un service :

```bash
rg "userService" -g "*.java"
```

Exemple résultat :

```
UserController.java

@Autowired
private UserService userService;
```

---

Chercher toutes les injections Spring :

```bash
rg "@Autowired" -g "*.java"
```

Résultat :

```
UserController.java
PaymentService.java
SecurityConfig.java
```

---

# 5. Recherche dans un projet WAR complet

Après compilation :

```
target/
└── myapp.war
```

Extraction :

```bash
unzip myapp.war -d myapp_exploded
```

Structure :

```
myapp_exploded/
├── WEB-INF/
│   ├── classes/
│   └── lib/
```

Recherche dans les classes déployées :

```bash
rg "jdbc:mysql" myapp_exploded
```

---

# 6. Recherche dans les configurations Tomcat

## Trouver le contexte Tomcat

```bash
rg "Context" $CATALINA_HOME/conf
```

Exemple :

```
server.xml

<Context path="/myapp"/>
```

---

## Trouver une datasource

Recherche :

```bash
rg "DataSource"
```

Exemple :

```xml
<Resource
    name="jdbc/MyDatabase"
    auth="Container"
    type="javax.sql.DataSource"
/>
```

---

## Trouver une URL de base de données

```bash
rg "jdbc:" .
```

Résultat :

```
application.properties

spring.datasource.url=jdbc:postgresql://localhost:5432/mydb
```

---

# 7. Recherche dans les logs Tomcat

Les logs sont souvent dans :

```
$CATALINA_HOME/logs/
```

---

## Trouver les erreurs Java

```bash
rg "ERROR" logs/
```

---

## Trouver les exceptions

```bash
rg "Exception" logs/
```

Exemple :

```
java.lang.NullPointerException
at com.company.service.UserService.java:45
```

---

## Trouver une erreur précise

```bash
rg "Connection refused" logs/
```

Résultat :

```
org.postgresql.util.PSQLException:
Connection refused
```

---

# 8. Recherche avec contexte

Voir les lignes avant et après :

```bash
rg -C 5 "NullPointerException" catalina.out
```

Résultat :

```
ligne avant
ligne avant

java.lang.NullPointerException

ligne après
ligne après
```

Options :

```
-A 10  -> lignes après
-B 10  -> lignes avant
-C 10  -> avant + après
```

---

# 9. Recherche insensible à la casse

Chercher :

```bash
rg -i "exception"
```

Trouve :

```
Exception
EXCEPTION
exception
```

---

# 10. Recherche avec plusieurs mots

## OR

Chercher plusieurs erreurs :

```bash
rg "ERROR|WARN|Exception" logs/
```

---

## AND avec pipe shell

Trouver les logs contenant deux informations :

```bash
rg "UserService" logs/ | rg "ERROR"
```

Exemple :

```
ERROR UserService login failed
```

---

# 11. Exclure les dossiers inutiles

Un projet Java contient souvent :

```
target/
.git/
node_modules/
```

Recherche propre :

```bash
rg "password" \
--glob '!target/**' \
--glob '!node_modules/**'
```

---

# 12. Recherche des annotations Java

## Controllers Spring MVC

```bash
rg "@RestController|@Controller"
```

---

## Services

```bash
rg "@Service"
```

---

## Repositories

```bash
rg "@Repository"
```

---

## Transactions

```bash
rg "@Transactional"
```

---

# 13. Recherche de mappings HTTP

Trouver les endpoints :

```bash
rg "@RequestMapping|@GetMapping|@PostMapping"
```

Exemple :

```java
@GetMapping("/users/{id}")
public User getUser()
```

---

Trouver un endpoint précis :

```bash
rg '"/users'
```

---

# 14. Recherche sécurité

## Trouver Spring Security

```bash
rg "SecurityFilterChain|WebSecurityConfigurerAdapter"
```

---

## Trouver les rôles

```bash
rg "ROLE_ADMIN"
```

Résultat :

```java
.hasRole("ADMIN")
```

---

# 15. Recherche SQL dans le code

Trouver les requêtes SQL :

```bash
rg "SELECT|INSERT|UPDATE|DELETE" -g "*.java"
```

---

Exemple :

```java
SELECT *
FROM users
WHERE email = ?
```

---

# 16. Recherche Hibernate / JPA

Trouver les entités :

```bash
rg "@Entity"
```

---

Trouver les relations :

```bash
rg "@OneToMany|@ManyToOne"
```

---

# 17. Recherche Maven

Trouver les dépendances :

```bash
rg "<dependency>" pom.xml
```

---

Trouver une librairie :

```bash
rg "spring-boot"
```

---

# 18. Recherche rapide dans un gros projet

Commande recommandée :

```bash
rg "motRecherche" \
--hidden \
--glob '!target/**' \
--glob '!*.class'
```

Explication :

```
--hidden       cherche aussi les fichiers cachés
!target/**     ignore les fichiers compilés
!*.class       ignore les binaires
```

---

# 19. Cas pratiques Tomcat

## Cas 1 : Trouver pourquoi une application ne démarre pas

Commande :

```bash
rg "ERROR|Exception|Caused by" $CATALINA_HOME/logs/
```

---

## Cas 2 : Trouver où une variable de configuration est utilisée

Variable :

```
my.application.url
```

Recherche :

```bash
rg "my.application.url"
```

---

## Cas 3 : Trouver qui appelle un service

Service :

```java
PaymentService
```

Commande :

```bash
rg "PaymentService"
```

---

## Cas 4 : Trouver tous les endpoints REST

```bash
rg "@.*Mapping"
```

---

# 20. Alias utiles

Ajouter dans `.bashrc` :

```bash
alias rjava='rg --glob "*.java"'
alias rlog='rg "ERROR|Exception" $CATALINA_HOME/logs'
alias rconfig='rg "jdbc:|url=|password="'
```

Utilisation :

```bash
rjava UserService
```

---

# 21. Commandes quotidiennes recommandées

| Besoin                       | Commande                    |
| ---------------------------- | --------------------------- |
| Trouver une classe           | `rg "class NomClasse"`      |
| Trouver une méthode          | `rg "nomMethode"`           |
| Chercher une erreur Tomcat   | `rg "ERROR" logs/`          |
| Trouver une config DB        | `rg "jdbc:"`                |
| Trouver un endpoint REST     | `rg "@.*Mapping"`           |
| Trouver une dépendance Maven | `rg "<dependency>" pom.xml` |
| Chercher uniquement Java     | `rg "texte" -g "*.java"`    |

---

# Conclusion

Pour un développeur Java travaillant avec Tomcat, les recherches les plus utiles sont :

```bash
rg "Exception" logs/
rg "@RestController"
rg "@Transactional"
rg "jdbc:"
rg "@.*Mapping"
rg "TODO|FIXME"
```

Avec ces commandes, l'exploration d'un gros projet WAR devient beaucoup plus rapide.
