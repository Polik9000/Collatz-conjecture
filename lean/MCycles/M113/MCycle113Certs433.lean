import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1728..1731
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1728 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1728 = true := by
  decide +kernel

theorem certs113_1729 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1729 = true := by
  decide +kernel

theorem certs113_1730 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1730 = true := by
  decide +kernel

theorem certs113_1731 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1731 = true := by
  decide +kernel

end Collatz
