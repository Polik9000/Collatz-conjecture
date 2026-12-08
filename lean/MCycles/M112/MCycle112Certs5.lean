import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 16..19
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_16 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_16 = true := by
  decide +kernel

theorem certs112_17 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_17 = true := by
  decide +kernel

theorem certs112_18 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_18 = true := by
  decide +kernel

theorem certs112_19 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_19 = true := by
  decide +kernel

end Collatz
