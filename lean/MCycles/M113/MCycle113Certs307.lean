import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1224..1227
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1224 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1224 = true := by
  decide +kernel

theorem certs113_1225 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1225 = true := by
  decide +kernel

theorem certs113_1226 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1226 = true := by
  decide +kernel

theorem certs113_1227 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1227 = true := by
  decide +kernel

end Collatz
