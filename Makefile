JAVAC = javac
JAVA = java
JFLAGS = -g -Xlint:unchecked

# directories
SRC_DIR = src
BIN_DIR = bin
PACKAGE = com.fedinabli.lox
MAIN_CLASS = Lox

# Find all java source files
SOURCES = $(shell find $(SRC_DIR) -name "*.java")
CLASSES = $(SOURCES:$(SRC_DIR)/%.java=$(BIN_DIR)/%.class)

# Timestamp for dependency tracking
TIMESTAMP = .build_timestamp

.PHONY: all compile run clear help jar

all: compile

compile: $(TIMESTAMP)

$(TIMESTAMP): $(SOURCES)
	@echo "Compiling Lox Java sources..."
	@mkdir -p $(BIN_DIR)
	$(JAVAC) $(JFLAGS) -d $(BIN_DIR) -cp $(SRC_DIR) $(SOURCES)
	@touch $(TIMESTAMP)
	@echo "Compilation completed"

# Run the Lox interpreter
run: compile
	$(JAVA) -cp $(BIN_DIR) $(PACKAGE).$(MAIN_CLASS)

# Run with arguments
run-args: compile
	$(JAVA) -cp $(BIN_DIR) $(PACKAGE).$(MAIN_CLASS) $(ARGS)

# Create executable JAR file
jar: compile
	@echo "Creating Lox JAR file..."
	cd $(BIN_DIR) && jar cfe ../lox.jar $(PACKAGE).$(MAIN_CLASS) com
	@echo "JAR file created: lox.jar"

# Run the JAR file
run-jar: jar
	$(JAVA) -jar lox.jar

clean:
	rm -rf $(BIN_DIR)/*
	rm -f $(TIMESTAMP)
	rm -f lox.jar
	@echo "Clean completed!"

