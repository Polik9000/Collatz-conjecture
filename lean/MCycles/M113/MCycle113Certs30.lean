import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 116..119
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_116 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_116 = true := by
  decide +kernel

theorem certs113_117 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_117 = true := by
  decide +kernel

theorem certs113_118 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_118 = true := by
  decide +kernel

theorem certs113_119 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_119 = true := by
  decide +kernel

end Collatz
