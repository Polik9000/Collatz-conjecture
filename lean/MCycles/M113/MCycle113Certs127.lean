import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 504..507
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_504 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_504 = true := by
  decide +kernel

theorem certs113_505 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_505 = true := by
  decide +kernel

theorem certs113_506 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_506 = true := by
  decide +kernel

theorem certs113_507 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_507 = true := by
  decide +kernel

end Collatz
