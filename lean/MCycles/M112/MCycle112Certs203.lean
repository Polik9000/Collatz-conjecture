import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 808..811
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_808 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_808 = true := by
  decide +kernel

theorem certs112_809 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_809 = true := by
  decide +kernel

theorem certs112_810 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_810 = true := by
  decide +kernel

theorem certs112_811 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_811 = true := by
  decide +kernel

end Collatz
