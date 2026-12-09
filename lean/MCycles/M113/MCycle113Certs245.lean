import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 976..979
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_976 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_976 = true := by
  decide +kernel

theorem certs113_977 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_977 = true := by
  decide +kernel

theorem certs113_978 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_978 = true := by
  decide +kernel

theorem certs113_979 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_979 = true := by
  decide +kernel

end Collatz
