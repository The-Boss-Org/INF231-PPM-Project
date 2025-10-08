# Makefile pour le projet PPM Image Processor
# Auteur: Équipe INF231 - 2025-2026

# Compilateur et options
CC = gcc
CFLAGS = -Wall -Wextra -std=c99 -I./src
LDFLAGS = -lm

# Dossiers
SRC_DIR = src
BIN_DIR = bin
OBJ_DIR = obj

# Fichiers sources et objets
SRCS = $(wildcard $(SRC_DIR)/*.c)
OBJS = $(patsubst $(SRC_DIR)/%.c,$(OBJ_DIR)/%.o,$(SRCS))
TARGET = $(BIN_DIR)/ppmviewer

# Règles de compilation
.PHONY: all clean directories

all: directories $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $^ $(LDFLAGS)

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	$(CC) $(CFLAGS) -c $< -o $@

# Création des répertoires nécessaires
directories:
	@mkdir -p $(BIN_DIR) $(OBJ_DIR)

# Nettoyage
clean:
	rm -rf $(BIN_DIR) $(OBJ_DIR)

# Installation (optionnel)
install: all
	@echo "Installation de PPM Image Processor..."
	@cp $(TARGET) /usr/local/bin/
	@echo "Installation terminée. Tapez 'ppmviewer' pour lancer le programme."

# Exécution de tests
test: all
	@echo "Exécution des tests..."
	@if [ -f $(TARGET) ]; then \
		echo "Tests du filtre médian..."; \
		$(TARGET) test_median; \
	else \
		echo "Erreur: Le programme n'a pas pu être compilé."; \
		exit 1; \
	fi

# Règle pour générer la documentation (nécessite Doxygen)
doc:
	@if command -v doxygen >/dev/null 2>&1; then \
		echo "Génération de la documentation..."; \
		doxygen Doxyfile; \
		echo "Documentation générée dans le dossier doc/"; \
	else \
		echo "Erreur: Doxygen n'est pas installé. Impossible de générer la documentation."; \
		exit 1; \
	fi
