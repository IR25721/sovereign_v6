# Sovereign V6 Import System - Production Release

This directory contains the necessary files to run the JV-Link Importer in a production environment.

## 📂 Contents

- **`src/`**: Complete source code (Modular Importer, Processors, Core).
- **`run_all_specs.bat`**: The execution script. Double-click to run the full import (Clean Slate -> All Specs).
- **`data/db/jv_modular_2025.db`**: Preserved database (~15GB).
- **`requirements.txt`**: Python dependencies.
- **`docs/`**: Technical design and walkthrough documentation.

## 🚀 Deployment Instructions

1. **Environment Setup**:
   - Ensure a 32-bit Python environment is available (required for JV-Link).
   - Install dependencies: `pip install -r requirements.txt`

2. **Execution**:
   - Run `run_all_specs.bat` to rebuild or update the database.
   - Note: The script is configured to **DELETE** the existing DB (`data/db/jv_modular_2025.db`) and start fresh. Modify the batch file if you wish to perform updates instead.

3. **Data**:
   - Technical details of the imported data are available in `docs/walkthrough.md`.

## ⚠️ Important Notes
- **JV-Link**: Ensure JV-Link is installed and configured on the target machine.
- **-303 Errors**: If encountered, ensure `data\db` directory exists (handled by batch) and consider clearing JV-Link cache if updating from a mismatched state.
