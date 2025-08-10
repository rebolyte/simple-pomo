# Simple Kotlin/JS Web App

https://kotlinlang.org/docs/js-project-setup.html

A basic Kotlin web application that compiles to JavaScript, built without any framework.

## Project Structure

```
simple-pomo/
├── build.gradle.kts          # Gradle build configuration
├── gradlew                   # Gradle wrapper script
├── gradle/wrapper/           # Gradle wrapper files
├── src/main/kotlin/main.kt  # Main Kotlin source code
├── index.html               # HTML file to load the compiled JS
└── README.md                # This file
```

## Prerequisites

- Java Development Kit (JDK) 8 or higher
- A modern web browser

## Building and Running

1. **Build the project:**

   ```bash
   ./gradlew build
   ```

2. **Run the development server:**

   ```bash
   ./gradlew browserDevelopmentRun
   ```

3. **Open your browser** and navigate to the URL shown in the terminal (usually `http://localhost:8080`)

## Development

- Edit `src/main/kotlin/main.kt` to modify the Kotlin code
- Edit `index.html` to modify the HTML structure
- Re-run the build command to see changes

## How it Works

1. Kotlin code in `main.kt` is compiled to JavaScript using the Kotlin/JS compiler
2. The compiled JavaScript is placed in `build/distributions/`
3. The HTML file loads this JavaScript and displays the result
4. The Kotlin code interacts with the DOM to update the page content
