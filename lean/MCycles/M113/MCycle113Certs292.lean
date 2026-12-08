import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1164..1167
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1164 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1164 = true := by
  decide +kernel

theorem certs113_1165 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1165 = true := by
  decide +kernel

theorem certs113_1166 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1166 = true := by
  decide +kernel

theorem certs113_1167 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1167 = true := by
  decide +kernel

end Collatz
