# Software Directory

**Status:** Awaiting Architecture Definition  
**Phase:** 0 - Project Definition

---

## Purpose

This directory will contain the image processing and photogrammetry pipeline once the following are defined:

### Required Prerequisites
- [ ] Camera selection (determines file formats)
- [ ] Processing software decision (Metashape, Meshroom, custom)
- [ ] Workflow automation requirements
- [ ] Calibration approach

---

## Future Structure

Once architecture is defined, this directory will contain:

```
/software
├── /ingest           # SD card offload and organization scripts
├── /processing       # Color correction and photogrammetry automation
├── /calibration      # Camera calibration profiles
├── /export           # 3D model export and conversion tools
├── requirements.txt  # Python dependencies
└── README.md         # Installation and usage instructions
```

---

## Planned Capabilities

The software pipeline will automate:
1. **Image Ingest:** Offload from SD cards, rename with timestamps
2. **Color Correction:** Underwater white balance and enhancement
3. **Photogrammetry:** Automated processing (camera alignment, dense cloud, mesh)
4. **Quality Control:** Detect blurry/unusable images
5. **Export:** Generate web-viewable 3D models

---

## Technology Decisions Pending

### Programming Language
- Python (most photogrammetry libraries)
- Bash/PowerShell (simple automation)
- Node.js (web viewer)

### Key Libraries (if Python)
- `rawpy` - RAW image decoding
- `opencv` - Image processing
- `colour-science` - Color correction
- Metashape Python API (if commercial license)
- `meshroom` or `openMVG` (if open source)

### Processing Location
- Local workstation (privacy, no upload time)
- Cloud processing (scalability, no local hardware requirement)
- Hybrid (preview local, final processing in cloud)

---

## Next Steps

1. Select photogrammetry software through trade study
2. Define processing workflow and automation level
3. Create requirements.txt with dependencies
4. Develop ingest scripts for chosen cameras
5. Test color correction algorithms on sample images
6. Implement automated photogrammetry pipeline
7. Create validation scripts for quality control

---

**Do not implement until:**
- Processing software is selected
- Camera file formats are known
- Workflow requirements are documented
- Sample test images are available for development
