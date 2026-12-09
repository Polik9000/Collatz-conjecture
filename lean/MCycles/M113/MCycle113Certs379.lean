import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1512..1515
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1512 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1512 = true := by
  decide +kernel

theorem certs113_1513 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1513 = true := by
  decide +kernel

theorem certs113_1514 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1514 = true := by
  decide +kernel

theorem certs113_1515 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1515 = true := by
  decide +kernel

end Collatz
