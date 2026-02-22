# Hardware Directory

This directory contains all mechanical and electrical design files for the dive photogrammetry rig.

## Directory Structure

### `/mechanical`
- **`/cad_source`**: Master CAD files (Fusion 360 .f3d or SolidWorks .sldprt)
- **`/exports`**: Neutral format exports (.STEP for CNC, .STL for 3D printing)
- **`/drawings`**: Engineering drawings with dimensions and tolerances (PDF)

### `/electrical`
- **`engineering_workbook.xlsx`**: The "calculator" spreadsheet containing:
  - Bill of Materials (BOM) with part numbers, quantities, costs
  - Power budget calculations
  - Component trade-off matrices
  - Thermal analysis
- **`/schematics`**: Wiring diagrams and circuit schematics (KiCad or PDF)
- **`/datasheets`**: Reference PDFs for components (Sony API manual, batteries, etc.)

## Bill of Materials (BOM)

The BOM is maintained in `engineering_workbook.xlsx` with the following columns:
- Part Number
- Description
- Quantity
- Unit Cost
- Total Cost
- Supplier
- Notes

**Estimated Total Cost:** $1,200 (target: <$1,500)

## Next Steps

1. Create mechanical CAD model in Fusion 360
2. Develop electrical schematic for trigger circuit
3. Populate BOM with real part numbers and pricing
4. Export fabrication files for housing prototype
