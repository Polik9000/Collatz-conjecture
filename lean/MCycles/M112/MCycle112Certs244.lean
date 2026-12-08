import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 972..975
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_972 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_972 = true := by
  decide +kernel

theorem certs112_973 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_973 = true := by
  decide +kernel

theorem certs112_974 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_974 = true := by
  decide +kernel

theorem certs112_975 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_975 = true := by
  decide +kernel

end Collatz
