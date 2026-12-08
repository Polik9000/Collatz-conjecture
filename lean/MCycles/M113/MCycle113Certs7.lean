import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 24..27
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_24 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_24 = true := by
  decide +kernel

theorem certs113_25 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_25 = true := by
  decide +kernel

theorem certs113_26 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_26 = true := by
  decide +kernel

theorem certs113_27 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_27 = true := by
  decide +kernel

end Collatz
