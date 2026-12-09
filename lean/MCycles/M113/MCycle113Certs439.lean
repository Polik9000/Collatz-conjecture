import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1752..1755
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1752 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1752 = true := by
  decide +kernel

theorem certs113_1753 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1753 = true := by
  decide +kernel

theorem certs113_1754 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1754 = true := by
  decide +kernel

theorem certs113_1755 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1755 = true := by
  decide +kernel

end Collatz
