import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 760..763
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_760 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_760 = true := by
  decide +kernel

theorem certs112_761 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_761 = true := by
  decide +kernel

theorem certs112_762 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_762 = true := by
  decide +kernel

theorem certs112_763 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_763 = true := by
  decide +kernel

end Collatz
