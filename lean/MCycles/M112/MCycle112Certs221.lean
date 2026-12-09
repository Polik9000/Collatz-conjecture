import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 880..883
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_880 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_880 = true := by
  decide +kernel

theorem certs112_881 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_881 = true := by
  decide +kernel

theorem certs112_882 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_882 = true := by
  decide +kernel

theorem certs112_883 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_883 = true := by
  decide +kernel

end Collatz
