import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 860..863
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_860 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_860 = true := by
  decide +kernel

theorem certs113_861 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_861 = true := by
  decide +kernel

theorem certs113_862 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_862 = true := by
  decide +kernel

theorem certs113_863 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_863 = true := by
  decide +kernel

end Collatz
