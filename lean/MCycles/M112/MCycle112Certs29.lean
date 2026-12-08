import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 112..115
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_112 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_112 = true := by
  decide +kernel

theorem certs112_113 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_113 = true := by
  decide +kernel

theorem certs112_114 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_114 = true := by
  decide +kernel

theorem certs112_115 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_115 = true := by
  decide +kernel

end Collatz
