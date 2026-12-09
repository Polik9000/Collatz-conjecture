import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 632..635
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_632 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_632 = true := by
  decide +kernel

theorem certs113_633 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_633 = true := by
  decide +kernel

theorem certs113_634 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_634 = true := by
  decide +kernel

theorem certs113_635 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_635 = true := by
  decide +kernel

end Collatz
