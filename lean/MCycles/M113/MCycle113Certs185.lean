import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 736..739
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_736 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_736 = true := by
  decide +kernel

theorem certs113_737 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_737 = true := by
  decide +kernel

theorem certs113_738 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_738 = true := by
  decide +kernel

theorem certs113_739 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_739 = true := by
  decide +kernel

end Collatz
