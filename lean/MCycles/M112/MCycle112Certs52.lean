import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 204..207
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_204 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_204 = true := by
  decide +kernel

theorem certs112_205 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_205 = true := by
  decide +kernel

theorem certs112_206 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_206 = true := by
  decide +kernel

theorem certs112_207 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_207 = true := by
  decide +kernel

end Collatz
