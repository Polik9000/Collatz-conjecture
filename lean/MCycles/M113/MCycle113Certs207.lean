import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 824..827
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_824 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_824 = true := by
  decide +kernel

theorem certs113_825 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_825 = true := by
  decide +kernel

theorem certs113_826 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_826 = true := by
  decide +kernel

theorem certs113_827 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_827 = true := by
  decide +kernel

end Collatz
