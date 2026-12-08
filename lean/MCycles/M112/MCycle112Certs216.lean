import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 860..863
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_860 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_860 = true := by
  decide +kernel

theorem certs112_861 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_861 = true := by
  decide +kernel

theorem certs112_862 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_862 = true := by
  decide +kernel

theorem certs112_863 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_863 = true := by
  decide +kernel

end Collatz
