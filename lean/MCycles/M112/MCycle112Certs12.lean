import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 44..47
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_44 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_44 = true := by
  decide +kernel

theorem certs112_45 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_45 = true := by
  decide +kernel

theorem certs112_46 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_46 = true := by
  decide +kernel

theorem certs112_47 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_47 = true := by
  decide +kernel

end Collatz
