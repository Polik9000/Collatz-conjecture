import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 672..675
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_672 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_672 = true := by
  decide +kernel

theorem certs112_673 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_673 = true := by
  decide +kernel

theorem certs112_674 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_674 = true := by
  decide +kernel

theorem certs112_675 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_675 = true := by
  decide +kernel

end Collatz
