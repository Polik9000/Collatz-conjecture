import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 552..555
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_552 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_552 = true := by
  decide +kernel

theorem certs112_553 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_553 = true := by
  decide +kernel

theorem certs112_554 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_554 = true := by
  decide +kernel

theorem certs112_555 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_555 = true := by
  decide +kernel

end Collatz
