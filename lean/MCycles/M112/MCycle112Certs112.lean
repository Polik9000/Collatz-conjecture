import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 444..447
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_444 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_444 = true := by
  decide +kernel

theorem certs112_445 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_445 = true := by
  decide +kernel

theorem certs112_446 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_446 = true := by
  decide +kernel

theorem certs112_447 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_447 = true := by
  decide +kernel

end Collatz
