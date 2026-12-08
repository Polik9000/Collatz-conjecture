import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 180..183
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_180 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_180 = true := by
  decide +kernel

theorem certs113_181 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_181 = true := by
  decide +kernel

theorem certs113_182 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_182 = true := by
  decide +kernel

theorem certs113_183 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_183 = true := by
  decide +kernel

end Collatz
