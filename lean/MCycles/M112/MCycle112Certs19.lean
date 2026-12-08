import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 72..75
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_72 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_72 = true := by
  decide +kernel

theorem certs112_73 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_73 = true := by
  decide +kernel

theorem certs112_74 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_74 = true := by
  decide +kernel

theorem certs112_75 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_75 = true := by
  decide +kernel

end Collatz
