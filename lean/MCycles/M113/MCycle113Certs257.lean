import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1024..1027
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1024 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1024 = true := by
  decide +kernel

theorem certs113_1025 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1025 = true := by
  decide +kernel

theorem certs113_1026 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1026 = true := by
  decide +kernel

theorem certs113_1027 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1027 = true := by
  decide +kernel

end Collatz
