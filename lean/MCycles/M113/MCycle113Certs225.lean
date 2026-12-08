import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 896..899
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_896 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_896 = true := by
  decide +kernel

theorem certs113_897 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_897 = true := by
  decide +kernel

theorem certs113_898 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_898 = true := by
  decide +kernel

theorem certs113_899 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_899 = true := by
  decide +kernel

end Collatz
