import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 204..207
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_204 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_204 = true := by
  decide +kernel

theorem certs113_205 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_205 = true := by
  decide +kernel

theorem certs113_206 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_206 = true := by
  decide +kernel

theorem certs113_207 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_207 = true := by
  decide +kernel

end Collatz
