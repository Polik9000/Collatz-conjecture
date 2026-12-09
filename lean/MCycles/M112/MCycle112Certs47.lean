import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 184..187
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_184 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_184 = true := by
  decide +kernel

theorem certs112_185 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_185 = true := by
  decide +kernel

theorem certs112_186 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_186 = true := by
  decide +kernel

theorem certs112_187 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_187 = true := by
  decide +kernel

end Collatz
