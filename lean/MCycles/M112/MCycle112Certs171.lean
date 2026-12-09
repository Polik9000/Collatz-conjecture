import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 680..683
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_680 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_680 = true := by
  decide +kernel

theorem certs112_681 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_681 = true := by
  decide +kernel

theorem certs112_682 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_682 = true := by
  decide +kernel

theorem certs112_683 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_683 = true := by
  decide +kernel

end Collatz
