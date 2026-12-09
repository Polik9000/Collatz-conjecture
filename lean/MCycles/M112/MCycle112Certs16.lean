import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 60..63
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_60 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_60 = true := by
  decide +kernel

theorem certs112_61 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_61 = true := by
  decide +kernel

theorem certs112_62 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_62 = true := by
  decide +kernel

theorem certs112_63 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_63 = true := by
  decide +kernel

end Collatz
