import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 48..51
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_48 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_48 = true := by
  decide +kernel

theorem certs113_49 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_49 = true := by
  decide +kernel

theorem certs113_50 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_50 = true := by
  decide +kernel

theorem certs113_51 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_51 = true := by
  decide +kernel

end Collatz
