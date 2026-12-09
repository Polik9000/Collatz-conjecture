import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 52..55
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_52 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_52 = true := by
  decide +kernel

theorem certs113_53 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_53 = true := by
  decide +kernel

theorem certs113_54 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_54 = true := by
  decide +kernel

theorem certs113_55 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_55 = true := by
  decide +kernel

end Collatz
