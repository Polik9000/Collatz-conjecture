import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 424..427
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_424 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_424 = true := by
  decide +kernel

theorem certs112_425 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_425 = true := by
  decide +kernel

theorem certs112_426 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_426 = true := by
  decide +kernel

theorem certs112_427 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_427 = true := by
  decide +kernel

end Collatz
