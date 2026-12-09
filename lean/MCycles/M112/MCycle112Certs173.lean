import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 688..691
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_688 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_688 = true := by
  decide +kernel

theorem certs112_689 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_689 = true := by
  decide +kernel

theorem certs112_690 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_690 = true := by
  decide +kernel

theorem certs112_691 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_691 = true := by
  decide +kernel

end Collatz
