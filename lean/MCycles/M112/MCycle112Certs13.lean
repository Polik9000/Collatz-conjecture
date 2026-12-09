import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 48..51
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_48 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_48 = true := by
  decide +kernel

theorem certs112_49 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_49 = true := by
  decide +kernel

theorem certs112_50 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_50 = true := by
  decide +kernel

theorem certs112_51 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_51 = true := by
  decide +kernel

end Collatz
