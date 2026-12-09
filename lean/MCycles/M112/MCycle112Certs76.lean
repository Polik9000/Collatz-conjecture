import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 300..303
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_300 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_300 = true := by
  decide +kernel

theorem certs112_301 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_301 = true := by
  decide +kernel

theorem certs112_302 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_302 = true := by
  decide +kernel

theorem certs112_303 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_303 = true := by
  decide +kernel

end Collatz
