import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 80..83
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_80 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_80 = true := by
  decide +kernel

theorem certs113_81 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_81 = true := by
  decide +kernel

theorem certs113_82 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_82 = true := by
  decide +kernel

theorem certs113_83 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_83 = true := by
  decide +kernel

end Collatz
