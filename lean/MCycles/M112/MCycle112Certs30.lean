import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 116..119
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_116 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_116 = true := by
  decide +kernel

theorem certs112_117 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_117 = true := by
  decide +kernel

theorem certs112_118 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_118 = true := by
  decide +kernel

theorem certs112_119 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_119 = true := by
  decide +kernel

end Collatz
