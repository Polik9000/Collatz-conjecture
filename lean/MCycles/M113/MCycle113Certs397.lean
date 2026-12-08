import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1584..1587
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1584 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1584 = true := by
  decide +kernel

theorem certs113_1585 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1585 = true := by
  decide +kernel

theorem certs113_1586 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1586 = true := by
  decide +kernel

theorem certs113_1587 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1587 = true := by
  decide +kernel

end Collatz
