import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 148..151
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_148 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_148 = true := by
  decide +kernel

theorem certs113_149 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_149 = true := by
  decide +kernel

theorem certs113_150 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_150 = true := by
  decide +kernel

theorem certs113_151 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_151 = true := by
  decide +kernel

end Collatz
