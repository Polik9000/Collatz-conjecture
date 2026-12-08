import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 800..803
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_800 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_800 = true := by
  decide +kernel

theorem certs113_801 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_801 = true := by
  decide +kernel

theorem certs113_802 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_802 = true := by
  decide +kernel

theorem certs113_803 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_803 = true := by
  decide +kernel

end Collatz
