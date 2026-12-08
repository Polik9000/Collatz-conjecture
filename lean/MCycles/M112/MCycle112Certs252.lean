import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1004..1007
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1004 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1004 = true := by
  decide +kernel

theorem certs112_1005 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1005 = true := by
  decide +kernel

theorem certs112_1006 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1006 = true := by
  decide +kernel

theorem certs112_1007 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1007 = true := by
  decide +kernel

end Collatz
