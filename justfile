# Justfile for Simple Kotlin/JS App
# Run with: just <command>

# Default command - show available commands
default:
    @just --list

# Build the project
build:
    @echo "Building Kotlin/JS app..."
    ./gradlew build

# Run the development server
dev:
    @echo "Starting development server..."
    ./gradlew jsBrowserDevelopmentRun --no-daemon

watch:
    @echo "Starting development server..."
    ./gradlew jsBrowserDevelopmentRun --continuous

test:
    ./gradlew check

# Clean build artifacts
clean:
    @echo "Cleaning build artifacts..."
    ./gradlew clean

# Show project status
status:
    @echo "Project: Simple Kotlin/JS App"
    @echo "Status: $(if [ -f build/dist/js/productionExecutable/simple-pomo.js ]; then echo "Built ✅"; else echo "Not built ❌"; fi)"
    @echo "Last build: $(if [ -f build/dist/js/productionExecutable/simple-pomo.js ]; then ls -la build/dist/js/productionExecutable/simple-pomo.js | awk '{print $6, $7, $8}'; else echo "Never"; fi)"

# Help command
help:
    @echo "Available commands:"
    @echo "  just build          - Build the project"
    @echo "  just dev            - Start development server"
    @echo "  just clean          - Clean build artifacts"
    @echo "  just status         - Show project status"
    @echo "  just help           - Show this help message"
