import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 820..823
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_820 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_820 = true := by
  decide +kernel

theorem certs112_821 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_821 = true := by
  decide +kernel

theorem certs112_822 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_822 = true := by
  decide +kernel

theorem certs112_823 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_823 = true := by
  decide +kernel

end Collatz
