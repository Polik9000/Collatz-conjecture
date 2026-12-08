import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 800..803
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_800 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_800 = true := by
  decide +kernel

theorem certs112_801 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_801 = true := by
  decide +kernel

theorem certs112_802 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_802 = true := by
  decide +kernel

theorem certs112_803 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_803 = true := by
  decide +kernel

end Collatz
