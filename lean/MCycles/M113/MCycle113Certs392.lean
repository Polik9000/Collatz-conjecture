import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1564..1567
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1564 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1564 = true := by
  decide +kernel

theorem certs113_1565 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1565 = true := by
  decide +kernel

theorem certs113_1566 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1566 = true := by
  decide +kernel

theorem certs113_1567 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1567 = true := by
  decide +kernel

end Collatz
