import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 160..163
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_160 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_160 = true := by
  decide +kernel

theorem certs113_161 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_161 = true := by
  decide +kernel

theorem certs113_162 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_162 = true := by
  decide +kernel

theorem certs113_163 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_163 = true := by
  decide +kernel

end Collatz
