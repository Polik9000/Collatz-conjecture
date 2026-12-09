import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1200..1203
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1200 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1200 = true := by
  decide +kernel

theorem certs113_1201 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1201 = true := by
  decide +kernel

theorem certs113_1202 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1202 = true := by
  decide +kernel

theorem certs113_1203 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1203 = true := by
  decide +kernel

end Collatz
