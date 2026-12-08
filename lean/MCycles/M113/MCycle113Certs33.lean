import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 128..131
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_128 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_128 = true := by
  decide +kernel

theorem certs113_129 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_129 = true := by
  decide +kernel

theorem certs113_130 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_130 = true := by
  decide +kernel

theorem certs113_131 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_131 = true := by
  decide +kernel

end Collatz
