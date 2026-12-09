import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 764..767
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_764 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_764 = true := by
  decide +kernel

theorem certs112_765 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_765 = true := by
  decide +kernel

theorem certs112_766 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_766 = true := by
  decide +kernel

theorem certs112_767 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_767 = true := by
  decide +kernel

end Collatz
