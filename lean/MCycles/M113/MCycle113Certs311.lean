import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1240..1243
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1240 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1240 = true := by
  decide +kernel

theorem certs113_1241 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1241 = true := by
  decide +kernel

theorem certs113_1242 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1242 = true := by
  decide +kernel

theorem certs113_1243 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1243 = true := by
  decide +kernel

end Collatz
