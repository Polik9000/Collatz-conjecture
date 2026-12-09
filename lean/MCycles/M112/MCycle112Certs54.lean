import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 212..215
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_212 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_212 = true := by
  decide +kernel

theorem certs112_213 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_213 = true := by
  decide +kernel

theorem certs112_214 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_214 = true := by
  decide +kernel

theorem certs112_215 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_215 = true := by
  decide +kernel

end Collatz
