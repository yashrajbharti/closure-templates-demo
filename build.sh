#!/bin/bash

# Create build directory if it doesn't exist
mkdir -p build

# Download Closure Templates compiler if not present
if [ ! -f "closure-templates-2020.jar" ]; then
    echo "Downloading Closure Templates compiler (2020-08-24) - supports classic syntax..."
    curl -L -o closure-templates-2020.jar "https://repo1.maven.org/maven2/com/google/template/soy/2020-08-24/soy-2020-08-24-SoyToJsSrcCompiler.jar"
fi

# No need for Closure Library - using minimal runtime

# Compile Soy templates
echo "Compiling Soy templates..."
java -jar closure-templates-2020.jar \
    --outputPathFormat build/{INPUT_FILE_NAME_NO_EXT}.js \
    --srcs simple-button.soy

echo "Build complete! Generated files in build/ directory"
echo "Run 'python3 -m http.server 8000' to start a local server"
