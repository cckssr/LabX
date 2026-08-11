#!/bin/bash

# Convert UI files to Python using pyside6-uic
#.venv/bin/pyside6-uic ./application/pyqt/mainwindow.ui -o ./application/pyqt/ui_mainwindow.py

.venv/bin/ruff format ./application/pyqt/ui_*.py

if [ $? -ne 0 ]; then
    echo "Error converting UI files"
    exit 1
fi
echo "UI files converted successfully"