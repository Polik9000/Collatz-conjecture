import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 632..635
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_632 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_632 = true := by
  decide +kernel

theorem certs112_633 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_633 = true := by
  decide +kernel

theorem certs112_634 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_634 = true := by
  decide +kernel

theorem certs112_635 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_635 = true := by
  decide +kernel

end Collatz
