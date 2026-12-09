import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1064..1067
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1064 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1064 = true := by
  decide +kernel

theorem certs112_1065 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1065 = true := by
  decide +kernel

theorem certs112_1066 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1066 = true := by
  decide +kernel

theorem certs112_1067 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1067 = true := by
  decide +kernel

end Collatz
