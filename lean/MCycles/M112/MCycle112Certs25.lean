import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 96..99
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_96 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_96 = true := by
  decide +kernel

theorem certs112_97 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_97 = true := by
  decide +kernel

theorem certs112_98 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_98 = true := by
  decide +kernel

theorem certs112_99 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_99 = true := by
  decide +kernel

end Collatz
