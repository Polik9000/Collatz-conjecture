import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1128..1131
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1128 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1128 = true := by
  decide +kernel

theorem certs113_1129 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1129 = true := by
  decide +kernel

theorem certs113_1130 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1130 = true := by
  decide +kernel

theorem certs113_1131 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1131 = true := by
  decide +kernel

end Collatz
