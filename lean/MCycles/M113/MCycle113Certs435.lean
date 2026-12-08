import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1736..1739
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1736 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1736 = true := by
  decide +kernel

theorem certs113_1737 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1737 = true := by
  decide +kernel

theorem certs113_1738 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1738 = true := by
  decide +kernel

theorem certs113_1739 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1739 = true := by
  decide +kernel

end Collatz
