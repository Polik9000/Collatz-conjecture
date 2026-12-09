import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1700..1703
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1700 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1700 = true := by
  decide +kernel

theorem certs113_1701 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1701 = true := by
  decide +kernel

theorem certs113_1702 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1702 = true := by
  decide +kernel

theorem certs113_1703 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1703 = true := by
  decide +kernel

end Collatz
