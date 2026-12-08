import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 136..139
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_136 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_136 = true := by
  decide +kernel

theorem certs113_137 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_137 = true := by
  decide +kernel

theorem certs113_138 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_138 = true := by
  decide +kernel

theorem certs113_139 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_139 = true := by
  decide +kernel

end Collatz
