import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 636..639
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_636 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_636 = true := by
  decide +kernel

theorem certs112_637 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_637 = true := by
  decide +kernel

theorem certs112_638 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_638 = true := by
  decide +kernel

theorem certs112_639 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_639 = true := by
  decide +kernel

end Collatz
