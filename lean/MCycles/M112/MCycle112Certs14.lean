import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 52..55
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_52 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_52 = true := by
  decide +kernel

theorem certs112_53 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_53 = true := by
  decide +kernel

theorem certs112_54 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_54 = true := by
  decide +kernel

theorem certs112_55 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_55 = true := by
  decide +kernel

end Collatz
