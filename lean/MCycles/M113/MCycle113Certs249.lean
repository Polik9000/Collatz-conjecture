import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 992..995
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_992 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_992 = true := by
  decide +kernel

theorem certs113_993 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_993 = true := by
  decide +kernel

theorem certs113_994 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_994 = true := by
  decide +kernel

theorem certs113_995 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_995 = true := by
  decide +kernel

end Collatz
