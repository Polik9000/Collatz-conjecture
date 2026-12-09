import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1792..1795
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1792 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1792 = true := by
  decide +kernel

theorem certs113_1793 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1793 = true := by
  decide +kernel

theorem certs113_1794 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1794 = true := by
  decide +kernel

theorem certs113_1795 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1795 = true := by
  decide +kernel

end Collatz
