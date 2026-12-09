import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 168..171
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_168 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_168 = true := by
  decide +kernel

theorem certs113_169 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_169 = true := by
  decide +kernel

theorem certs113_170 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_170 = true := by
  decide +kernel

theorem certs113_171 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_171 = true := by
  decide +kernel

end Collatz
