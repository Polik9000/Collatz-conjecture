import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 804..807
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_804 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_804 = true := by
  decide +kernel

theorem certs112_805 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_805 = true := by
  decide +kernel

theorem certs112_806 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_806 = true := by
  decide +kernel

theorem certs112_807 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_807 = true := by
  decide +kernel

end Collatz
