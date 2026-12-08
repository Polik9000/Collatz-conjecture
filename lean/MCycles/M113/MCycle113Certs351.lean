import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1400..1403
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1400 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1400 = true := by
  decide +kernel

theorem certs113_1401 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1401 = true := by
  decide +kernel

theorem certs113_1402 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1402 = true := by
  decide +kernel

theorem certs113_1403 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1403 = true := by
  decide +kernel

end Collatz
