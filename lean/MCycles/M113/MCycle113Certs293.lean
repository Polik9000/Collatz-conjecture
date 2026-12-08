import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1168..1171
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1168 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1168 = true := by
  decide +kernel

theorem certs113_1169 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1169 = true := by
  decide +kernel

theorem certs113_1170 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1170 = true := by
  decide +kernel

theorem certs113_1171 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1171 = true := by
  decide +kernel

end Collatz
