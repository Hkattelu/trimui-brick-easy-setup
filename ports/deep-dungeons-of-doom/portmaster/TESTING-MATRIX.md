# Testing matrix

Record actual results before claiming device, firmware or display support. This matrix covers the portable `29735ea9...` runtime. It passed silent native checks on the original TrimUI Brick with NX Redux at 1024×768; ordinary-play audio and performance review is pending. Himan accepted the earlier `9df2b904...` PortMaster Test, including buttons and in-game Exit. That acceptance does not establish the rebuilt runtime's audible quality or performance.

| Device | Firmware | Resolution | Status |
| --- | --- | --- | --- |
| Original TrimUI Brick | NX Redux | 1024×768 | Portable candidate: silent menu/input/Exit/underrun checks passed; ordinary play pending |
| Not yet available | Rocknix (Wayland/Sway, Panfrost or libmali) | Not tested | Not tested |
| Not yet available | muOS (fbdev, libmali) | Not tested | Not tested |
| Not yet available | dArkOS (kmsdrm, current libmali) | Not tested | Not tested |
| Not yet available | Knulli (kmsdrm, libmali) | Not tested | Not tested |
| Not yet available | AmberELEC (legacy libmali) | Not tested | Not tested |

Only the A133P has hardware evidence. RK3326, RK3566, H700, Snapdragon 865/662 and Amlogic S922X are untested. The recommended 640×480, 1280×720 and 720×720 gameplay checks remain open. Resizing catalogue artwork does not validate gameplay at that resolution.

The contribution candidate still needs tests on the relevant supported firmware and hardware combinations and their native resolutions. Record launch, controls, gameplay, audio, save/reload and Exit results for each combination; do not infer a pass from architecture or display size alone.

The separate Focal candidate has silent native checks on the original Brick with NX Redux using both NX and catalogue Weston. Menu, Adventure, Back and Exit were exercised with NX Weston; a forced underrun, menu input and Start+Select were exercised with catalogue Weston. These checks do not establish audible quality, performance or user acceptance. Other firmware and hardware remain untested.
