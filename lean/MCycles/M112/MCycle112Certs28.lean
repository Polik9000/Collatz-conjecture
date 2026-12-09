import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 108..111
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_108 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_108 = true := by
  decide +kernel

theorem certs112_109 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_109 = true := by
  decide +kernel

theorem certs112_110 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_110 = true := by
  decide +kernel

theorem certs112_111 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_111 = true := by
  decide +kernel

end Collatz
