# Utiliser l'image officielle Maven avec OpenJDK 8
FROM maven:3.8.6-openjdk-8-slim

# Définir le répertoire de travail
WORKDIR /app

# Copier les fichiers de configuration Maven
COPY pom.xml .

# Télécharger les dépendances (pour optimiser le cache Docker)
RUN mvn dependency:go-offline -B

# Copier le code source
COPY src ./src

# Compiler et exécuter les tests
RUN mvn clean compile test-compile

# Commande par défaut pour exécuter les tests
CMD ["mvn", "test"]

