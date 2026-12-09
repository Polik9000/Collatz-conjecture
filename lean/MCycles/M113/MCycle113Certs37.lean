import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 144..147
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_144 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_144 = true := by
  decide +kernel

theorem certs113_145 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_145 = true := by
  decide +kernel

theorem certs113_146 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_146 = true := by
  decide +kernel

theorem certs113_147 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_147 = true := by
  decide +kernel

end Collatz
