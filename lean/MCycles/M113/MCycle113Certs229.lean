import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 912..915
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_912 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_912 = true := by
  decide +kernel

theorem certs113_913 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_913 = true := by
  decide +kernel

theorem certs113_914 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_914 = true := by
  decide +kernel

theorem certs113_915 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_915 = true := by
  decide +kernel

end Collatz
