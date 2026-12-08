import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 808..811
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_808 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_808 = true := by
  decide +kernel

theorem certs113_809 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_809 = true := by
  decide +kernel

theorem certs113_810 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_810 = true := by
  decide +kernel

theorem certs113_811 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_811 = true := by
  decide +kernel

end Collatz
