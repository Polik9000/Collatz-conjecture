import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 84..87
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_84 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_84 = true := by
  decide +kernel

theorem certs112_85 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_85 = true := by
  decide +kernel

theorem certs112_86 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_86 = true := by
  decide +kernel

theorem certs112_87 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_87 = true := by
  decide +kernel

end Collatz
