import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 644..647
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_644 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_644 = true := by
  decide +kernel

theorem certs112_645 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_645 = true := by
  decide +kernel

theorem certs112_646 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_646 = true := by
  decide +kernel

theorem certs112_647 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_647 = true := by
  decide +kernel

end Collatz
