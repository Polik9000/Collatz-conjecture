import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 120..123
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_120 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_120 = true := by
  decide +kernel

theorem certs113_121 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_121 = true := by
  decide +kernel

theorem certs113_122 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_122 = true := by
  decide +kernel

theorem certs113_123 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_123 = true := by
  decide +kernel

end Collatz
