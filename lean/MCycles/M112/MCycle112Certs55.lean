import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 216..219
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_216 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_216 = true := by
  decide +kernel

theorem certs112_217 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_217 = true := by
  decide +kernel

theorem certs112_218 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_218 = true := by
  decide +kernel

theorem certs112_219 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_219 = true := by
  decide +kernel

end Collatz
