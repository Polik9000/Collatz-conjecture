import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 764..767
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_764 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_764 = true := by
  decide +kernel

theorem certs113_765 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_765 = true := by
  decide +kernel

theorem certs113_766 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_766 = true := by
  decide +kernel

theorem certs113_767 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_767 = true := by
  decide +kernel

end Collatz
