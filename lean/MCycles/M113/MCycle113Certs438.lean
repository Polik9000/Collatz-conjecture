import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1748..1751
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1748 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1748 = true := by
  decide +kernel

theorem certs113_1749 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1749 = true := by
  decide +kernel

theorem certs113_1750 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1750 = true := by
  decide +kernel

theorem certs113_1751 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1751 = true := by
  decide +kernel

end Collatz
