import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 660..663
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_660 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_660 = true := by
  decide +kernel

theorem certs113_661 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_661 = true := by
  decide +kernel

theorem certs113_662 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_662 = true := by
  decide +kernel

theorem certs113_663 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_663 = true := by
  decide +kernel

end Collatz
