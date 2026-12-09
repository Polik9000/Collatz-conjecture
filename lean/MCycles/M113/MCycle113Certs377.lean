import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1504..1507
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1504 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1504 = true := by
  decide +kernel

theorem certs113_1505 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1505 = true := by
  decide +kernel

theorem certs113_1506 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1506 = true := by
  decide +kernel

theorem certs113_1507 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1507 = true := by
  decide +kernel

end Collatz
