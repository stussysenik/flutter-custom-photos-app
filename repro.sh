#!/bin/bash
set -e

# Run flutter analyze to ensure no warnings or errors
echo "Running flutter analyze..."
flutter analyze

# Run flutter test (if there are any)
echo "Running flutter test..."
flutter test
