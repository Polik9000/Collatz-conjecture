import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 96..99
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_96 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_96 = true := by
  decide +kernel

theorem certs113_97 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_97 = true := by
  decide +kernel

theorem certs113_98 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_98 = true := by
  decide +kernel

theorem certs113_99 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_99 = true := by
  decide +kernel

end Collatz
