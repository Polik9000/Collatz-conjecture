import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 108..111
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_108 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_108 = true := by
  decide +kernel

theorem certs113_109 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_109 = true := by
  decide +kernel

theorem certs113_110 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_110 = true := by
  decide +kernel

theorem certs113_111 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_111 = true := by
  decide +kernel

end Collatz
