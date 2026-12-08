import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 172..175
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_172 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_172 = true := by
  decide +kernel

theorem certs113_173 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_173 = true := by
  decide +kernel

theorem certs113_174 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_174 = true := by
  decide +kernel

theorem certs113_175 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_175 = true := by
  decide +kernel

end Collatz
