import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 36..39
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_36 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_36 = true := by
  decide +kernel

theorem certs112_37 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_37 = true := by
  decide +kernel

theorem certs112_38 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_38 = true := by
  decide +kernel

theorem certs112_39 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_39 = true := by
  decide +kernel

end Collatz
