import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 152..155
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_152 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_152 = true := by
  decide +kernel

theorem certs112_153 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_153 = true := by
  decide +kernel

theorem certs112_154 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_154 = true := by
  decide +kernel

theorem certs112_155 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_155 = true := by
  decide +kernel

end Collatz
