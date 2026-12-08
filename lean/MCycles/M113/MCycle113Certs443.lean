import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1768..1771
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1768 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1768 = true := by
  decide +kernel

theorem certs113_1769 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1769 = true := by
  decide +kernel

theorem certs113_1770 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1770 = true := by
  decide +kernel

theorem certs113_1771 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1771 = true := by
  decide +kernel

end Collatz
