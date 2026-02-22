# Software Pipeline Document

<!--
📚 LEARNING NOTES - WHAT IS A SOFTWARE PIPELINE DOCUMENT?

This document defines the data processing pipeline that transforms raw images
from your cameras into usable 3D models of dive sites.

"Pipeline" is a metaphor from manufacturing: raw material enters one end,
processed product exits the other end. Each stage adds value and passes output
to the next stage. If any stage fails, the whole pipeline fails.

Your pipeline stages (roughly):
  [Raw Images on Camera Cards]
    → [Ingest: Transfer + Organize]
    → [Preprocessing: Demosaic, Correct, Export]
    → [Photogrammetry: Align + Reconstruct + Texture]
    → [Export: 3D Model + Ortho + Point Cloud]
    → [Archive: Backup + Metadata]

Who writes this: Software Engineer (your Python/data engineering hat!)
Who reads this:
- Camera architect (to confirm image format assumptions)
- Firmware architect (to understand metadata needs from trigger log)
- Future-you doing post-processing at 2am after a cold dive

Industry context:
Professional photogrammetry pipelines (Matterport, Leica, NavVis) are highly
automated and can process millions of images. For a learning project, you'll 
build a pipeline that:
- Automates the tedious parts (ingest, renaming, organization)
- Documents the Metashape workflow (manual steps made explicit)
- Provides quality checking at each stage
- Builds your Python + CV skill set

Your existing Python and computer vision background makes this your STRONGEST
engineering domain on this project. Use it to build something impressive.
-->

**Document Status:** [Not Started / Draft / In Review / Approved]  
**Version:** 0.1  
**Last Updated:** 2026-02-13  
**Owner:** [Your Name] - Software Engineer  
**Phase:** 0 - Project Definition

---

## ⚠️ PREREQUISITES BEFORE FILLING THIS DOCUMENT

<!--
📚 LEARNING: The software pipeline depends on knowing what data it will receive.
You can design the architecture without knowing camera make/model, but
implementation details depend on image format, metadata format, etc.
-->

- [ ] `01_Requirements.md` completed (data management requirements defined)
- [ ] `03_Camera_Architecture.md` reviewed (understand image format, metadata)
- [ ] `06_Firmware_Architecture.md` reviewed (understand trigger log format from firmware)
- [ ] ADR-001: Camera Selection completed (determines image format, EXIF structure)
- [ ] Metashape workflow researched (understand what Metashape needs as input)
- [ ] Storage requirements estimated (how much space per dive?)
- [ ] Target deliverable format defined (what does "done" look like for each dive site?)

---

## Document Purpose

This document defines the complete software pipeline for the Underwater Photogrammetry Rig, including:
- Ingest and organization (getting images off cameras and organized)
- Preprocessing (image quality and format preparation for photogrammetry)
- Photogrammetry workflow (Metashape or equivalent)
- Quality assurance at each stage
- Export and delivery formats
- Archive and backup strategy
- Host-side firmware log processing

**Related Documents:**
- `01_Requirements.md` - Software and data management requirements (REQ-SW-*, REQ-DATA-*)
- `03_Camera_Architecture.md` - Image format, EXIF metadata structure
- `06_Firmware_Architecture.md` - Trigger log format (timestamp ↔ image correlation)
- `09_Test_Plan.md` - Software pipeline test cases (TC-SW-*)
- `10_Build_Guide.md` - How to install and configure the pipeline

---

## Table of Contents

1. [Requirements Summary](#1-requirements-summary)
2. [Pipeline Architecture Overview](#2-pipeline-architecture-overview)
3. [Stage 1: Ingest Module](#3-stage-1-ingest-module)
4. [Stage 2: Preprocessing Module](#4-stage-2-preprocessing-module)
5. [Stage 3: Photogrammetry Workflow](#5-stage-3-photogrammetry-workflow)
6. [Stage 4: Quality Assurance](#6-stage-4-quality-assurance)
7. [Stage 5: Export Module](#7-stage-5-export-module)
8. [Stage 6: Archive and Backup](#8-stage-6-archive-and-backup)
9. [Firmware Log Integration](#9-firmware-log-integration)
10. [Development Environment](#10-development-environment)
11. [Interface Specifications](#11-interface-specifications)
12. [Validation Plan](#12-validation-plan)
13. [Open Questions](#13-open-questions)
14. [Next Steps](#14-next-steps)

---

## 1. Requirements Summary

<!--
📚 LEARNING: Software requirements for a data pipeline focus on:
- Data fidelity (don't lose or corrupt data)
- Reproducibility (same inputs → same outputs, every time)
- Automation (minimize manual steps that introduce human error)
- Traceability (know exactly what was done to produce each output)
- Performance (process a full dive in a reasonable time)

These are classic data engineering requirements.
-->

### 1.1 Driving Software Requirements

Pull from `01_Requirements.md` - REQ-SW-* and REQ-DATA-* series:

| Req ID | Requirement | Pipeline Implication | Priority |
|:-------|:------------|:---------------------|:---------|
| REQ-SW-001 | [TBD - image organization] | Ingest naming convention | High |
| REQ-SW-002 | [TBD - backup before processing] | Never process originals | Critical |
| REQ-SW-003 | [TBD - processing time] | Performance requirement | Medium |
| REQ-DATA-001 | [TBD - storage per dive] | Storage architecture | High |
| REQ-DATA-002 | [TBD - archive retention] | Backup strategy | High |
| REQ-DATA-003 | [TBD - deliverable format] | Export format | High |
| REQ-DATA-004 | [TBD - metadata requirements] | EXIF handling | Medium |

<!--
💡 TIP: The most important data pipeline principle:
NEVER MODIFY OR DELETE ORIGINAL DATA.
Always work on copies. Always have backups before processing.
If your pipeline has a bug, you want to be able to rerun it on untouched originals.
This is the first rule of every professional data engineering team.
-->

### 1.2 Volume Estimates

<!--
📚 LEARNING: Estimate data volumes now to plan storage and processing time.
These are rough calculations - refine after first real dive.
-->

**Per stereo pair:** ~[TBD] MB (2 × [TBD] MP × [RAW/JPEG])  
**Per dive (estimated pairs):** ~[TBD] pairs ([TBD] min dive, [TBD] sec/trigger)  
**Per dive (estimated total):** ~[TBD] GB  
**Per year (estimated dives):** ~[TBD] dives × [TBD] GB = [TBD] GB/year

<!--
Example calculation (fill in with actual values):
- Camera: 20MP resolution, RAW = ~25MB per image
- Stereo pair = 2 images = ~50MB
- Dive: 50 min, trigger every 5 seconds = 600 pairs
- Per dive: 600 × 50MB = 30GB of raw images
- Annual (2 dives/month): 24 dives × 30GB = 720GB/year

This tells you:
- Need 2TB storage minimum for one year
- Need fast drives (SSD preferred for processing)
- Offsite backup must handle ~700GB/year
-->

---

## 2. Pipeline Architecture Overview

<!--
📚 LEARNING: PIPELINE DESIGN PRINCIPLES

1. IDEMPOTENT: Running the same stage twice produces the same result.
   If stage 2 fails halfway through and you restart it, it shouldn't corrupt data.
   
2. ATOMIC: Each stage either completes fully or leaves data untouched.
   "Half-processed" data is often worse than unprocessed data.
   
3. TRACEABLE: Every output can be traced back to its input.
   "Which source images produced this 3D model?" should always be answerable.
   
4. LOGGED: Every significant action is logged with timestamp and outcome.
   When something goes wrong (and it will), logs tell you what happened.

5. FAIL FAST: Detect errors early and stop rather than propagate bad data.
   Better to abort at Stage 1 than discover corruption at Stage 5.
-->

### 2.1 Data Flow Diagram

```
┌─────────────────────────────────────────────────────────────────┐
│                    CAMERA CARDS (raw images)                     │
│                    FIRMWARE LOG (trigger timestamps)             │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│ STAGE 1: INGEST                                                  │
│ - Copy images from cards to /data/dive_NN/00_raw/               │
│ - Import firmware trigger log                                    │
│ - Verify checksums (no corruption during transfer)              │
│ - Rename images to canonical format                              │
│ - Extract EXIF metadata to sidecar files                        │
│ STATUS: Either PASS (proceed) or FAIL (stop, investigate)       │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│ STAGE 2: PREPROCESSING                                           │
│ - Quality gate: flag blurry/underexposed images                 │
│ - RAW conversion (if applicable)                                 │
│ - Color correction baseline                                      │
│ - Export to /data/dive_NN/01_processed/                         │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│ STAGE 3: PHOTOGRAMMETRY (Metashape or equivalent)               │
│ - Load stereo image pairs                                        │
│ - Camera calibration (intrinsic from calibration session)       │
│ - Align photos (feature detection + matching)                   │
│ - Dense point cloud generation                                   │
│ - Mesh generation + texturing                                   │
│ - Output to /data/dive_NN/02_models/                            │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│ STAGE 4: QUALITY ASSURANCE                                       │
│ - Point cloud density check                                      │
│ - Coverage map (which areas have good/poor reconstruction)       │
│ - Scale accuracy check (if scale bars used)                     │
│ - Output quality report                                          │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│ STAGE 5: EXPORT                                                  │
│ - 3D model (OBJ, PLY, or FBX)                                   │
│ - Orthomosaic (GeoTIFF if GPS available)                        │
│ - Point cloud (LAS, PLY)                                        │
│ - Report PDF                                                     │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│ STAGE 6: ARCHIVE                                                 │
│ - Verify all outputs complete                                    │
│ - Upload to cloud storage (Backblaze B2, AWS S3, etc.)          │
│ - Update dive log / catalog                                      │
└─────────────────────────────────────────────────────────────────┘
```

### 2.2 Directory Structure per Dive

```
/data/dive_NN_SITENAME_DATE/
├── /00_raw/                     ← NEVER MODIFY - originals only
│   ├── /cam1/                   ← Raw images from camera 1
│   │   └── CAM1_NNNN.ARW       ← Canonical naming (camera_sequence)
│   ├── /cam2/
│   │   └── CAM2_NNNN.ARW
│   ├── trigger_log.csv          ← Firmware trigger log (from serial)
│   └── ingest_manifest.json     ← Checksums, file list, ingest metadata
│
├── /01_processed/               ← Processed inputs for photogrammetry
│   ├── /pairs/                  ← Stereo pairs organized together
│   │   └── pair_NNNN/
│   │       ├── cam1.tiff
│   │       └── cam2.tiff
│   ├── preprocessing_log.json   ← What was done, QA flags
│   └── /rejected/               ← Images that failed QA (with reason)
│
├── /02_models/                  ← Photogrammetry outputs
│   ├── project.psx              ← Metashape project file
│   ├── /point_cloud/
│   ├── /mesh/
│   ├── /textures/
│   └── processing_report.pdf    ← Metashape processing report
│
├── /03_exports/                 ← Final deliverables
│   ├── model.obj + .mtl         ← 3D model (web viewable)
│   ├── pointcloud.ply           ← Point cloud
│   ├── ortho.tiff               ← Orthomosaic (if applicable)
│   └── dive_summary.pdf         ← Human-readable summary
│
└── dive_metadata.json           ← Site info, diver, conditions, equipment
```

---

## 3. Stage 1: Ingest Module

<!--
📚 LEARNING: Ingest is deceptively important.
"Just copying files" introduces a surprising number of failure modes:
- Filesystem corruption during copy (SD card errors)
- Incomplete copies (cable unplugged mid-transfer)
- Naming collisions (both cameras may produce DSC_0001.JPG)
- Missing files (camera rolled over file numbering)
- Clock drift between cameras (EXIF timestamps diverge)

Professional data pipelines use:
- Checksums to verify copy integrity
- Atomic operations (copy to temp, verify, rename - never partial copies)
- Manifest files (list of all expected files with metadata)
- Idempotency (if ingest is re-run, it doesn't duplicate data)
-->

### 3.1 Ingest Script Design

**Script location:** `/software/ingest/ingest.py`  
**Input:** SD card mount point(s) or directory  
**Output:** `/data/dive_NN/00_raw/` with manifest

**Algorithm:**
```python
# Pseudocode - implement after camera model is known

def ingest_dive(cam1_source, cam2_source, output_dir, trigger_log=None):
    """
    Copy images from camera cards to organized dive directory.
    
    Args:
        cam1_source: Path to Camera 1 SD card or directory
        cam2_source: Path to Camera 2 SD card or directory  
        output_dir: Destination /data/dive_NN/00_raw/
        trigger_log: Optional path to firmware trigger log CSV
    
    Returns:
        IngestManifest with success/failure details
    """
    
    # Step 1: Enumerate source files
    cam1_files = enumerate_images(cam1_source)
    cam2_files = enumerate_images(cam2_source)
    
    # Step 2: Verify counts match (same number of images from each camera)
    if len(cam1_files) != len(cam2_files):
        log_warning(f"Camera count mismatch: {len(cam1_files)} vs {len(cam2_files)}")
        # Don't fail - could be legitimate (missed trigger) - just flag it
    
    # Step 3: Copy with integrity verification
    for i, (f1, f2) in enumerate(zip(cam1_files, cam2_files)):
        dest1 = output_dir / "cam1" / f"CAM1_{i:04d}{f1.suffix}"
        dest2 = output_dir / "cam2" / f"CAM2_{i:04d}{f2.suffix}"
        
        copy_and_verify(f1, dest1)   # Copy then verify MD5 checksum
        copy_and_verify(f2, dest2)
    
    # Step 4: Import trigger log
    if trigger_log:
        shutil.copy(trigger_log, output_dir / "trigger_log.csv")
    
    # Step 5: Write manifest
    manifest = build_manifest(output_dir, cam1_files, cam2_files)
    manifest.save(output_dir / "ingest_manifest.json")
    
    return manifest
```

### 3.2 File Naming Convention

<!--
📚 LEARNING: File naming is more important than it seems.
A good naming convention:
- Sorts correctly in filesystem (zero-padded numbers)
- Encodes enough info to identify the file without opening it
- Is consistent between cameras (easy to find pairs)
- Avoids special characters that break some tools

Convention for this project:
  CAM[N]_[DIVE]_[SEQ].[EXT]
  
  CAM1 = Camera 1 (left)
  CAM2 = Camera 2 (right)
  DIVE = 4-digit dive number (0001)
  SEQ  = 4-digit capture sequence number (0001)
  EXT  = .ARW (Sony RAW), .CR3 (Canon), .JPG, etc.
  
Examples:
  CAM1_0047_0123.ARW  ← Camera 1, Dive 47, Image 123
  CAM2_0047_0123.ARW  ← Camera 2, Dive 47, Image 123 (same capture moment!)
  
The matching SEQ number is the link between stereo pairs.
-->

**Camera 1 images:** `CAM1_{dive:04d}_{seq:04d}.{ext}`  
**Camera 2 images:** `CAM2_{dive:04d}_{seq:04d}.{ext}`  
**Dive directory:** `dive_{dive:04d}_{site_code}_{date_YYYYMMDD}`  
**Example:** `dive_0047_COLVOS_20260315/00_raw/cam1/CAM1_0047_0123.ARW`

### 3.3 Manifest File Format

```json
{
  "dive_id": "0047",
  "site": "Colvos Passage",
  "date": "2026-03-15",
  "ingest_timestamp": "2026-03-15T19:45:00Z",
  "ingest_version": "1.0.0",
  "cameras": {
    "cam1": {
      "source_path": "/Volumes/CAM1CARD/DCIM/",
      "file_count": 312,
      "total_bytes": 7800000000,
      "first_exif_timestamp": "2026-03-15T11:23:45Z",
      "last_exif_timestamp": "2026-03-15T12:17:33Z"
    },
    "cam2": { "[similar]": "..." }
  },
  "files": [
    {
      "filename": "CAM1_0047_0001.ARW",
      "md5": "a1b2c3d4e5f6...",
      "size_bytes": 25000000,
      "exif_timestamp": "2026-03-15T11:23:45Z",
      "sequence": 1
    }
  ],
  "trigger_log_imported": true,
  "warnings": ["Camera count mismatch at sequence 123: 1 vs 0"],
  "status": "COMPLETE"
}
```

---

## 4. Stage 2: Preprocessing Module

<!--
📚 LEARNING: RAW IMAGE PROCESSING

If your cameras shoot RAW format (recommended for photogrammetry!), you need to
convert to TIFF or JPEG before Metashape can use them.

RAW format contains:
- Sensor data before demosaicing (Bayer pattern interpolation)
- Full bit depth (12 or 14 bit vs 8 bit JPEG)
- All metadata

Why RAW for photogrammetry:
- More control over exposure/white balance in post
- Higher dynamic range (important for underwater contrast)
- Consistent color pipeline (RAW → controlled processing → consistent results)
- No JPEG compression artifacts

RAW conversion tools:
- darktable: Free, open-source, scriptable, excellent quality
- rawtherapee: Free, open-source, batch capable
- dcraw: Command-line, scriptable, widely used in pipelines
- Adobe Camera Raw: Good quality, requires Adobe subscription
- libraw: C library, use from Python via rawpy

Recommended for pipeline: rawpy (Python wrapper for libraw)
pip install rawpy imageio
-->

### 4.1 RAW Conversion Settings

**Tool:** [TBD - rawpy recommended]  
**Output format:** 16-bit TIFF (preserves full bit depth for photogrammetry)  
**Demosaicing algorithm:** [TBD - AAHD or AHD for quality, or simple for speed]  
**White balance:** [TBD - fixed per dive? auto? custom underwater setting?]  
**Noise reduction:** [TBD - minimal recommended for photogrammetry feature detection]  
**Sharpening:** None (let photogrammetry software handle)

<!--
⚠️ COMMON MISTAKE: Applying heavy noise reduction or sharpening before photogrammetry.
Photogrammetry feature detection relies on accurate texture information.
Noise reduction destroys texture detail. Sharpening introduces ringing artifacts.
Convert RAW to TIFF with minimal processing, then let Metashape work on clean data.
-->

### 4.2 Quality Assessment Module

<!--
📚 LEARNING: Automatically flag images that will cause problems in photogrammetry.
Better to detect bad images before running a multi-hour Metashape job.

Common image quality issues:
1. Motion blur: Too much camera movement during exposure
2. Focus error: Subject out of focus (common at macro distances)
3. Underexposure: Too dark for feature detection
4. Overexposure: Clipped highlights lose texture
5. Backscatter: Water particles illuminated by strobes → false features
-->

**Blur detection:**
```python
# Laplacian variance method - low value = blurry image
def is_blurry(image_path, threshold=100.0):
    """Returns True if image is likely too blurry for photogrammetry."""
    img = cv2.imread(str(image_path), cv2.IMREAD_GRAYSCALE)
    laplacian_var = cv2.Laplacian(img, cv2.CV_64F).var()
    return laplacian_var < threshold
```

<!--
💡 TIP: The blur threshold depends on your scene and camera.
Calibrate by manually labeling 50-100 images as "acceptable" or "blurry",
then find the threshold that best separates them.
Start with 100.0 and adjust based on your data.
-->

**Exposure check:**
```python
def check_exposure(image_path, low_threshold=0.05, high_threshold=0.95):
    """Check for significant under/over exposure."""
    img = imageio.imread(str(image_path))
    mean_brightness = img.mean() / img.max()
    
    if mean_brightness < low_threshold:
        return "UNDEREXPOSED"
    elif mean_brightness > high_threshold:
        return "OVEREXPOSED"
    return "OK"
```

**QA output:**
- Each image flagged as PASS / WARN / REJECT with reason
- Rejected images moved to `/01_processed/rejected/`
- QA summary report showing pass rates per dive

### 4.3 Stereo Pair Correlation

<!--
📚 LEARNING: After ingest, both cameras should have paired images.
Verify that each CAM1_NNNN has a corresponding CAM2_NNNN.
A missing pair means one camera missed a trigger.

Mismatch causes:
- Trigger not received by one camera (hardware issue)
- Camera buffer full (shooting too fast)
- Camera had reached end of card

Each unmatched image is a wasted shot that won't contribute to photogrammetry.
Flag them and include in QA report.
-->

**Pair verification:**
```python
def verify_pairs(cam1_dir, cam2_dir):
    """Find any unpaired images between cameras."""
    cam1_seqs = {extract_sequence(f) for f in cam1_dir.glob("CAM1_*.ARW")}
    cam2_seqs = {extract_sequence(f) for f in cam2_dir.glob("CAM2_*.ARW")}
    
    missing_in_cam2 = cam1_seqs - cam2_seqs
    missing_in_cam1 = cam2_seqs - cam1_seqs
    
    return {
        "paired_count": len(cam1_seqs & cam2_seqs),
        "cam1_only": sorted(missing_in_cam2),
        "cam2_only": sorted(missing_in_cam1),
        "pair_rate": len(cam1_seqs & cam2_seqs) / max(len(cam1_seqs), len(cam2_seqs))
    }
```

---

## 5. Stage 3: Photogrammetry Workflow

<!--
📚 LEARNING: PHOTOGRAMMETRY SOFTWARE OPTIONS

Several tools can do Structure-from-Motion (SfM) photogrammetry:

Agisoft Metashape (formerly PhotoScan):
- Industry standard for professional photogrammetry
- Excellent underwater/stereo support
- Python API for automation
- Cost: ~$180/year (standard) or $3,500 (professional perpetual)
- Most common in marine science community

Reality Capture:
- Very fast processing (GPU accelerated)
- Good quality
- Pay-per-use pricing model
- Less Python automation support

COLMAP:
- Free, open-source
- Research-grade quality
- Command-line based (excellent for automation)
- Slower than commercial tools
- Great learning tool

OpenDroneMap (ODM):
- Free, open-source
- Designed for aerial, can work for underwater
- Docker-based deployment

For your project: Metashape is recommended because:
- Best documentation for underwater photogrammetry
- Python API enables automation
- Used by majority of marine researchers
- Highest quality reconstruction

Reference papers to read:
- Bryson et al. (2017) "Characterisation of marine invertebrate communities using stereo-video"
- Burns et al. (2015) "The feasibility of using structure-from-motion photogrammetry for reef fish stereo-BRUV surveys"
- Shortis (2015) "Calibration techniques for accurate measurements by underwater camera systems"
-->

### 5.1 Metashape Workflow Steps

<!--
📚 LEARNING: Metashape processing has a specific optimal order.
Don't skip steps or change the order - each builds on the previous.

The Python API mirrors the GUI workflow exactly, so you can develop/test manually
in the GUI, then automate the same workflow in Python.
-->

**Step 1: Create Project and Load Photos**
```python
# Metashape Python API example (adapt to your version)
import Metashape

doc = Metashape.Document()
doc.save(project_path)

chunk = doc.addChunk()
chunk.addPhotos(list_of_image_paths)

# Set camera calibration (from calibration session - see 03_Camera_Architecture.md)
# [TBD - load intrinsic calibration from calibration file]
```

**Step 2: Align Photos (Feature Detection + Matching)**
```python
chunk.matchPhotos(
    downscale=1,           # 0=Ultra, 1=High, 2=Medium, 4=Low - start with 1
    generic_preselection=True,
    reference_preselection=True,  # Use GPS/timestamps if available
    filter_mask=False,
    mask_tiepoints=False,
    keypoint_limit=40000,
    tiepoint_limit=4000
)

chunk.alignCameras(
    adaptive_fitting=True,
    reset_alignment=False
)

# [TBD - evaluate alignment quality, abort if too many unaligned cameras]
```

**Step 3: Build Dense Point Cloud**
```python
chunk.buildDepthMaps(
    downscale=2,           # 1=Ultra, 2=High, 4=Medium - high is usually sufficient
    filter_mode=Metashape.MildFiltering  # Important for underwater turbidity
)

chunk.buildPointCloud(
    point_confidence=True,
    point_colors=True
)

# [TBD - apply point cloud filters for noise removal]
```

**Step 4: Build Mesh and Textures**
```python
chunk.buildModel(
    surface_type=Metashape.Arbitrary,  # For underwater structure
    interpolation=Metashape.EnabledInterpolation,
    face_count=Metashape.MediumFaceCount
)

chunk.buildUV(
    mapping_mode=Metashape.GenericMapping,
    count=1
)

chunk.buildTexture(
    blending_mode=Metashape.MosaicBlending,
    texture_size=4096
)
```

### 5.2 Stereo Camera Setup in Metashape

<!--
📚 LEARNING: STEREO CAMERA HANDLING IN METASHAPE

Metashape treats stereo cameras in a specific way.
You need to tell it which cameras form stereo pairs.

Options:
1. Let Metashape figure it out (uses EXIF timestamps to group simultaneous shots)
2. Create a calibration group for each camera (fix intrinsics per-camera)
3. Use camera rig (tell Metashape the cameras have fixed relative position)

For precise metric photogrammetry:
- Fix intrinsic calibration per camera (don't let Metashape optimize intrinsics)
- Use underwater calibration (calibrate in water, not in air!)
- Set up camera groups (CAM1 group, CAM2 group)

Reference: Agisoft Metashape Manual, Chapter on Calibration
-->

**Camera setup in Metashape:**
- Camera group: CAM1 (all cam1 images)
- Camera group: CAM2 (all cam2 images)
- Calibration: [TBD - loaded from calibration file, fixed or floating]
- Camera accuracy: [TBD - set based on stereo baseline measurement accuracy]

### 5.3 Automation Script

<!--
📚 LEARNING: AUTOMATING METASHAPE WITH PYTHON

Metashape has a complete Python API that mirrors the GUI.
An automation script should:
1. Load a configuration file (don't hardcode parameters)
2. Run all processing steps with appropriate parameters
3. Export all required outputs
4. Generate a processing log
5. Save the project file

Your Python background makes this very achievable.
The Metashape Python API reference is at:
https://www.agisoft.com/pdf/metashape_python_api_2_0_0.pdf
-->

**Script location:** `/software/processing/metashape_workflows/process_dive.py`

**Configuration file format (per-dive):**
```yaml
# dive_config.yaml
dive_id: "0047"
site: "Colvos Passage"
date: "2026-03-15"

processing:
  align_accuracy: "high"      # ultra, high, medium, low
  depth_quality: "high"       # ultra, high, medium, low
  mesh_face_count: "medium"   # high, medium, low
  
calibration:
  cam1_calibration: "/software/calibration/cam1_2026-03.xml"
  cam2_calibration: "/software/calibration/cam2_2026-03.xml"
  fix_calibration: true       # Don't optimize camera intrinsics
  
export:
  point_cloud: true
  mesh: true
  textures: true
  orthomosaic: false          # Requires GPS reference
```

---

## 6. Stage 4: Quality Assurance

<!--
📚 LEARNING: PHOTOGRAMMETRY QUALITY METRICS

After Metashape runs, how do you know the result is good?

Key quality indicators:
1. Alignment rate: What % of images were successfully aligned?
   Good: > 95% | Acceptable: 80-95% | Poor: < 80% (investigate)

2. Reprojection error: How far (in pixels) are 3D points from their 2D measurements?
   Good: < 0.5 px | Acceptable: 0.5-1.0 px | Poor: > 1.0 px

3. Point cloud density: Points per m² of reconstructed surface
   Good: [TBD based on camera resolution and depth] | depends on requirements

4. Coverage map: Are there holes in the reconstruction?
   Good: No holes in target area | Check edges and occlusions

5. Scale accuracy: If you have scale bars, how accurate is the reconstruction?
   Good: < 1% error | Depends on photogrammetry application

All of these are available from Metashape's processing report (PDF + XML).
Parse the XML report programmatically to create your own QA dashboard.
-->

### 6.1 Automated QA Checks

| Check | Good | Acceptable | Fail | Action on Fail |
|:------|:-----|:-----------|:-----|:---------------|
| Alignment rate | > 95% | 80-95% | < 80% | Review rejected images, re-process |
| Reprojection error | < 0.5 px | 0.5-1.0 px | > 1.0 px | Check calibration |
| Point cloud density | [TBD] pts/m² | [TBD] | [TBD] | More coverage overlap needed |
| Camera coverage | 0 holes | Small holes at edges | Large holes | Resurvey area |

### 6.2 QA Report Generation

**Script:** `/software/processing/generate_qa_report.py`  
**Inputs:** Metashape report XML, point cloud, mesh  
**Output:** QA report PDF / JSON  
**Includes:**
- Processing parameters used
- Alignment statistics
- Point cloud statistics
- Coverage visualization
- Pass/fail assessment

---

## 7. Stage 5: Export Module

<!--
📚 LEARNING: EXPORT FORMAT SELECTION

Different downstream uses require different formats:

3D Model Viewers (Sketchfab, web):
- GLB/GLTF: Best for web, compact, widely supported
- OBJ + MTL: Universal, easy to inspect, widely supported
- FBX: Better for animation tools (less relevant here)

Analysis Tools (CloudCompare, MeshLab, GIS):
- PLY: Universal point cloud and mesh format
- LAS/LAZ: Industry standard for point clouds with metadata
- FBX or OBJ: Mesh formats

GIS / Mapping:
- GeoTIFF: Orthomosaic with geographic coordinate system
- Requires GPS control points or estimated coordinates
- Very useful for site mapping

For sharing / archiving:
- OBJ + textures (ZIP): Widely compatible, inspectable without special tools
- E57: Professional 3D scan exchange format

For your project V1: OBJ + textures + PLY point cloud covers most use cases.
-->

**Export formats:**
| Format | Use | Script | Notes |
|:-------|:----|:-------|:------|
| .OBJ + .MTL + textures | 3D viewing, sharing | `export_obj.py` | ZIP for distribution |
| .PLY | Point cloud analysis | `export_ply.py` | Include color + confidence |
| .PDF | Processing report | Metashape built-in | Include in dive archive |
| .JSON | Machine-readable metadata | `export_metadata.py` | For pipeline integration |

---

## 8. Stage 6: Archive and Backup

<!--
📚 LEARNING: BACKUP STRATEGY - THE 3-2-1 RULE

3 copies of data
2 different media types (e.g., local SSD + external drive)
1 offsite copy (cloud storage)

For photogrammetry data:
- Raw images are irreplaceable (you can't re-dive the exact same conditions)
- Processed outputs can be regenerated if you keep the raw images
- Therefore: raw images are CRITICAL to backup, processed outputs are nice-to-have

Storage cost considerations:
- Local SSD: Fast access, expensive per GB (~$100/TB)
- External HDD: Slower, cheaper (~$25/TB)
- Cloud (Backblaze B2): $6/TB/month = $72/TB/year
- Cold cloud (AWS Glacier): $1/TB/month but retrieval costs apply

For your volume (~[TBD] GB/year raw):
- Working storage: NAS or external drive for active dives
- Archive: Backblaze B2 or similar for long-term
- Offline: Occasional cold copy on external drive stored offsite
-->

### 8.1 Backup Tiers

| Tier | Storage | Content | Frequency | Cost |
|:-----|:--------|:--------|:----------|:-----|
| Working | Local SSD | Current season dives (all files) | Continuous | [TBD] |
| Near archive | External HDD | All dives (raw + processed) | After each dive | [TBD] |
| Cloud archive | Backblaze B2 | Raw images (originals only) | After each dive | [TBD] |

### 8.2 Dive Catalog

<!--
📚 LEARNING: Keep a catalog of all dive sessions.
This becomes increasingly valuable as you build up a library of dive sites.

A simple approach: a master CSV or SQLite database with one row per dive containing:
- Dive ID, date, site name, conditions, equipment config, output quality, notes

More sophisticated: integrate with dive log software (SubSurface is open-source, excellent)
-->

**Catalog location:** `/data/dive_catalog.csv` or SQLite database  
**Fields:** dive_id, date, site, depth_max, duration, visibility, temp, equipment_version, image_count, alignment_rate, notes  
**Script:** `/software/ingest/update_catalog.py`

---

## 9. Firmware Log Integration

<!--
📚 LEARNING: WHY CORRELATE FIRMWARE LOGS WITH IMAGES?

Your firmware logs a timestamp and sequence number for every trigger event.
Your images have EXIF timestamps.

By correlating these, you can:
1. Know EXACTLY which physical trigger event produced which image files
2. Detect if any triggers missed (firmware fired but no image appeared)
3. Add trigger metadata to each image (sequence number, GPS time if available)
4. Debug timing issues (was the trigger actually synchronized?)

This is the bridge between the firmware world and the software world.
The trigger sequence number is the primary key linking both domains.
-->

### 9.1 Trigger Log Format

From `06_Firmware_Architecture.md` Section 7.2, the firmware sends:
```
TRIG,<seq>,<timestamp_us>,<cam1_status>,<cam2_status>
```

### 9.2 Correlation Algorithm

```python
def correlate_triggers_to_images(trigger_log_path, cam1_dir, cam2_dir):
    """
    Match firmware trigger events to image files using sequence numbers.
    
    The firmware sequence number and EXIF sequence number should match.
    If they don't, something was missed.
    
    Returns: DataFrame with one row per trigger, linked to image filenames
    """
    # Load trigger log
    triggers = pd.read_csv(trigger_log_path, 
                           names=['type', 'seq', 'timestamp_us', 'cam1', 'cam2'])
    triggers = triggers[triggers['type'] == 'TRIG']
    
    # Load image files and extract sequence numbers from filenames
    cam1_images = {extract_seq(f): f for f in cam1_dir.glob("CAM1_*.ARW")}
    cam2_images = {extract_seq(f): f for f in cam2_dir.glob("CAM2_*.ARW")}
    
    # Build correlation table
    correlation = []
    for _, trigger in triggers.iterrows():
        seq = trigger['seq']
        correlation.append({
            'trigger_seq': seq,
            'trigger_timestamp_us': trigger['timestamp_us'],
            'cam1_file': cam1_images.get(seq, None),  # None = missed
            'cam2_file': cam2_images.get(seq, None),
            'cam1_status': trigger['cam1'],
            'cam2_status': trigger['cam2'],
            'paired': seq in cam1_images and seq in cam2_images
        })
    
    return pd.DataFrame(correlation)
```

---

## 10. Development Environment

<!--
📚 LEARNING: Your existing Python experience is a major asset here.
This section documents the tech stack to ensure reproducibility.
Use a virtual environment - it prevents dependency conflicts between projects.
-->

### 10.1 Tech Stack

**Language:** Python 3.10+  
**Package management:** pip + requirements.txt OR conda environment  
**Key dependencies:**

```
# requirements.txt (populate as you finalize tool choices)
rawpy>=0.18        # RAW image processing
imageio>=2.31      # Image I/O
opencv-python>=4.8 # Image analysis (blur detection, etc.)
Pillow>=10.0       # General image handling
numpy>=1.24        # Array operations
pandas>=2.0        # Data manipulation (trigger logs, catalogs)
pathlib            # Path handling (standard library)
tqdm               # Progress bars for batch operations
rich               # Pretty terminal output / logging
pyserial>=3.5      # Serial port for reading firmware log in real-time
# Metashape Python API installed separately (see Agisoft docs)
```

### 10.2 Repository Structure for Software

```
/software
├── /ingest
│   ├── ingest.py              ← Main ingest script
│   ├── verify_pairs.py        ← Stereo pair verification
│   └── update_catalog.py      ← Dive catalog maintenance
│
├── /processing
│   ├── /metashape_workflows
│   │   ├── process_dive.py    ← Full Metashape automation
│   │   ├── calibrate.py       ← Calibration session processing
│   │   └── configs/           ← Per-project YAML configs
│   ├── preprocess.py          ← RAW conversion + QA
│   └── generate_qa_report.py  ← QA report generation
│
├── /calibration
│   ├── extract_calibration.py ← Extract calibration from Metashape
│   └── /calibration_data/     ← Stored calibration files per date
│
├── /export
│   ├── export_obj.py
│   ├── export_ply.py
│   └── export_metadata.py
│
├── /firmware_utils
│   ├── read_trigger_log.py    ← Real-time serial log capture
│   └── correlate_images.py    ← Link trigger events to images
│
└── /tests
    ├── test_ingest.py
    ├── test_preprocessing.py
    └── test_correlation.py
```

---

## 11. Interface Specifications

### 11.1 Software ↔ Firmware Interface

| Data | Direction | Format | Transport | Notes |
|:-----|:---------:|:-------|:----------|:------|
| Trigger events | FW → SW | CSV text lines | USB Serial | See 06_Firmware Section 7.2 |
| Status messages | FW → SW | CSV text lines | USB Serial | Periodic |
| Error events | FW → SW | CSV text lines | USB Serial | On occurrence |

### 11.2 Software ↔ Camera Interface

| Data | Direction | Format | Transport | Notes |
|:-----|:---------:|:-------|:----------|:------|
| Raw images | Camera → SW | [TBD format: ARW/CR3/JPG] | SD card / USB | After dive |
| EXIF metadata | Camera → SW | Embedded in image | In file | Includes timestamp |

### 11.3 Software ↔ Metashape Interface

| Data | Direction | Format | Notes |
|:-----|:---------:|:-------|:------|
| Input images | SW → MS | TIFF (16-bit) | After preprocessing |
| Camera calibration | SW → MS | XML (Metashape format) | Fixed intrinsics |
| Project file | MS ↔ SW | .PSX | Metashape project |
| Processing report | MS → SW | PDF + XML | QA input |
| Exports | MS → SW | OBJ, PLY, GeoTIFF | Final outputs |

---

## 12. Validation Plan

| Test Case | Requirement | Method | Pass Criteria | Notes |
|:---------|:------------|:-------|:--------------|:------|
| TC-SW-001 | Ingest integrity | Copy test files, verify checksums | All checksums match | Test with known good data |
| TC-SW-002 | Naming convention | Run ingest on test images | Names match convention | |
| TC-SW-003 | Pair detection | Inject deliberate mismatch | Mismatch detected and flagged | |
| TC-SW-004 | Blur detection | Run on known blurry/sharp set | Correct classification rate > 90% | Manual ground truth |
| TC-SW-005 | Trigger correlation | Use synthetic trigger log + images | 100% correct correlation | |
| TC-SW-006 | Full pipeline test | Run end-to-end on bench test data | Complete output, no errors | Use data from /dive_00_bench_test |
| TC-SW-007 | Processing reproducibility | Run same data twice | Bit-identical outputs | Idempotency test |

---

## 13. Open Questions

| ID | Question | Impact | Research Method | Status |
|:---|:---------|:-------|:----------------|:-------|
| Q-SW-001 | What RAW format does selected camera produce? | Ingest + conversion | ADR-001 dependent | Blocked |
| Q-SW-002 | Does EXIF sequence number match firmware sequence number? | Correlation logic | Camera testing | Open |
| Q-SW-003 | What Metashape version and license tier? | Automation API | Budget decision | Open |
| Q-SW-004 | Should underwater calibration be loaded from file or estimated per-dive? | Calibration strategy | Research papers | Open |
| Q-SW-005 | What is target point cloud density for reef documentation? | QA thresholds | Literature review | Open |
| Q-SW-006 | Should pipeline be run locally or cloud (AWS Batch)? | Infrastructure | Cost/performance trade | Open |
| Q-SW-007 | What dive catalog format integrates best with SubSurface? | Catalog design | SubSurface docs | Open |

---

## 14. Next Steps

### Before Implementation Can Begin

1. **Complete ADR-001** (Camera Selection) → determines RAW format, EXIF structure
2. **Confirm Metashape license** → determines automation API availability
3. **Run bench test session** → get real images to develop against
4. **Research underwater calibration methodology** → defines calibration module design

### Development Sequence (Once ADRs Complete)

5. **Ingest module first** → enables all other development, builds on your Python skills
6. **Trigger log correlation** → requires firmware to be generating logs
7. **Preprocessing module** → RAW conversion, QA checks
8. **Manual Metashape workflow** → document by hand before automating
9. **Metashape automation** → Python API once manual workflow is solid
10. **Export module** → straightforward once Metashape outputs exist
11. **QA module** → can be developed in parallel with above

### Recommended First Project

**Start with ingest.py + unit tests.**
- Pure Python, no hardware needed
- Uses only pathlib, hashlib (standard library), pandas
- Directly useful: you'll use it after every dive
- Tests your understanding of the pipeline design

---

## Revision History

| Version | Date | Author | Changes |
|:--------|:-----|:-------|:--------|
| 0.1 | 2026-02-13 | [Your Name] | Initial template created |
| | | | |
