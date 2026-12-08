import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 44..47
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_44 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_44 = true := by
  decide +kernel

theorem certs113_45 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_45 = true := by
  decide +kernel

theorem certs113_46 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_46 = true := by
  decide +kernel

theorem certs113_47 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_47 = true := by
  decide +kernel

end Collatz
