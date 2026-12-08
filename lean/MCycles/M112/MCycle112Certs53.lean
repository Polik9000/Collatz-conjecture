import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 208..211
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_208 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_208 = true := by
  decide +kernel

theorem certs112_209 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_209 = true := by
  decide +kernel

theorem certs112_210 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_210 = true := by
  decide +kernel

theorem certs112_211 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_211 = true := by
  decide +kernel

end Collatz
