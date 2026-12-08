import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 164..167
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_164 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_164 = true := by
  decide +kernel

theorem certs113_165 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_165 = true := by
  decide +kernel

theorem certs113_166 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_166 = true := by
  decide +kernel

theorem certs113_167 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_167 = true := by
  decide +kernel

end Collatz
