import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 996..999
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_996 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_996 = true := by
  decide +kernel

theorem certs113_997 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_997 = true := by
  decide +kernel

theorem certs113_998 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_998 = true := by
  decide +kernel

theorem certs113_999 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_999 = true := by
  decide +kernel

end Collatz
