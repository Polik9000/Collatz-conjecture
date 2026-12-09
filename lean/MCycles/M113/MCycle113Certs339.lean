import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1352..1355
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1352 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1352 = true := by
  decide +kernel

theorem certs113_1353 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1353 = true := by
  decide +kernel

theorem certs113_1354 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1354 = true := by
  decide +kernel

theorem certs113_1355 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1355 = true := by
  decide +kernel

end Collatz
