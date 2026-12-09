import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 60..63
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_60 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_60 = true := by
  decide +kernel

theorem certs113_61 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_61 = true := by
  decide +kernel

theorem certs113_62 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_62 = true := by
  decide +kernel

theorem certs113_63 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_63 = true := by
  decide +kernel

end Collatz
