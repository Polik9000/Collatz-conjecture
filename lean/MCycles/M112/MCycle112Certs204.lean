import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 812..815
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_812 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_812 = true := by
  decide +kernel

theorem certs112_813 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_813 = true := by
  decide +kernel

theorem certs112_814 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_814 = true := by
  decide +kernel

theorem certs112_815 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_815 = true := by
  decide +kernel

end Collatz
