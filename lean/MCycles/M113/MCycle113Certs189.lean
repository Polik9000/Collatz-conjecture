import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 752..755
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_752 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_752 = true := by
  decide +kernel

theorem certs113_753 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_753 = true := by
  decide +kernel

theorem certs113_754 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_754 = true := by
  decide +kernel

theorem certs113_755 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_755 = true := by
  decide +kernel

end Collatz
