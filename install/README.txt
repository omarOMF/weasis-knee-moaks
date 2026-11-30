Knee MOAKS for Weasis 4.8.1
===========================

Install (once)
On a Mac:
1. Quit Weasis.
2. Right-click "Install-Knee-MOAKS.command" and choose Open, then click Open again.
   If macOS refuses ("unidentified developer"), either allow it in System Settings >
   Privacy & Security > Open Anyway, or open Terminal and run:
     bash ~/Downloads/weasis-knee-moaks/Install-Knee-MOAKS.command
On Windows (Weasis 4.8.1 installed with its Windows installer):
1. Quit Weasis.
2. Unzip the download (right-click > Extract All), then double-click
   "Install-Knee-MOAKS-Windows.cmd". If Windows warns "Windows protected your PC", click
   More info > Run anyway.
Then Weasis opens with the plugin. The "Knee MOAKS" panel is in the right-hand tool area of the
DICOM viewer, and a "MOAKS marker" button is in the toolbar.

To update: download the new zip and run the installer again (Mac or Windows). The build number
shows at the bottom of the panel.

Next time, open Weasis with:
   Mac:     ~/Weasis-plugins/knee-moaks/Open Weasis with Knee MOAKS.command
   Windows: "Open Weasis with Knee MOAKS" on your desktop
(Weasis opened another way starts without the plugin.)

Scoring
- While reading: press "MOAKS marker", click the finding on the image, and pick one of eight
  structures (patella, trochlea, femur, tibia; medial or lateral). That's all; keep reading.
- To score: double-click a marker on the image (or click a structure in the panel). The panel
  comes to the front, open on the right. "Clear" empties everything scored in that structure.
- Soft tissue (effusion, Hoffa, ligaments, cysts and bursae, loose bodies) is under "Whole knee".
- Markers are small open crosshairs with a short tag (MF = medial femur, LT = lateral tibia...),
  coloured by the worst score under that structure. Point at one to see its full name and
  scores. On other slices a marker shows as a tiny faint plus.
- Delete a marker: click it and press Delete; or right-click (two-finger / Control-click) it and
  choose Delete marker; or press the red Delete next to it in the panel. "Hide markers" (bottom
  of the panel) hides them all; the right-click menu can also delete all markers on the knee.
- Anything not scored is saved as normal when you press "Finish knee".

Files (in your home folder, KneeMOAKS: on a Mac Finder > Go > Home, on Windows
C:\Users\<you>\KneeMOAKS; "Files" at the bottom of the panel opens the folder, right-click it
to choose another)
- knee_moaks_long.csv   one row per scored field
- knee_moaks_wide.csv   one row per knee read
- knee_moaks_markers.csv  one row per marker, position in patient mm
Rows are kept per study, knee, visit and reader; saving again replaces that read's rows.
