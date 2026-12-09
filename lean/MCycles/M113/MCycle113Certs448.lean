import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1788..1791
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1788 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1788 = true := by
  decide +kernel

theorem certs113_1789 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1789 = true := by
  decide +kernel

theorem certs113_1790 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1790 = true := by
  decide +kernel

theorem certs113_1791 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1791 = true := by
  decide +kernel

end Collatz
