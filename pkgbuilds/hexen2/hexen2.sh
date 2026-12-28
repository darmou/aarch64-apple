#!/bin/bash
export LD_LIBRARY_PATH="/usr/lib/hexen2/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
exec /usr/lib/hexen2/glhexen2 -basedir "${HEXEN2_BASEDIR:-$HOME/.local/share/uhexen2}" "$@"
