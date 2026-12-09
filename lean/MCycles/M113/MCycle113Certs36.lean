import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 140..143
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_140 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_140 = true := by
  decide +kernel

theorem certs113_141 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_141 = true := by
  decide +kernel

theorem certs113_142 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_142 = true := by
  decide +kernel

theorem certs113_143 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_143 = true := by
  decide +kernel

end Collatz
