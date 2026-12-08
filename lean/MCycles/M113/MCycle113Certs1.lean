import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 0..3
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_0 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_0 = true := by
  decide +kernel

theorem certs113_1 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1 = true := by
  decide +kernel

theorem certs113_2 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_2 = true := by
  decide +kernel

theorem certs113_3 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_3 = true := by
  decide +kernel

end Collatz
