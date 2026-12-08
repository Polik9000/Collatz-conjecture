import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 376..379
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_376 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_376 = true := by
  decide +kernel

theorem certs112_377 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_377 = true := by
  decide +kernel

theorem certs112_378 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_378 = true := by
  decide +kernel

theorem certs112_379 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_379 = true := by
  decide +kernel

end Collatz
