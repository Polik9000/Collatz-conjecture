import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 320..323
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_320 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_320 = true := by
  decide +kernel

theorem certs112_321 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_321 = true := by
  decide +kernel

theorem certs112_322 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_322 = true := by
  decide +kernel

theorem certs112_323 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_323 = true := by
  decide +kernel

end Collatz
