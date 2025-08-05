let rcid = "$Id: am_map.c,v 1.4 1997/02/03 21:24:33 b1 Exp $"

import "std.io"

import "z_zone"
import "doomdef"
import "st_stuff"
import "p_local"
import "w_wad"

import "m_cheat"
import "i_system"

// Needs access to LFB.
import "v_video"

// State.
import "doomstat"
import "r_state"

// Data.
import "dstrings"


// For use if I do wals with outsides/insides
let REDS = 265 - 5 * 16
let REDRANGE = 16
let BLUES = 256 - 4 * 16 + 8
let BLUERANGE = 8
let GREENS = 7 * 16
let GREENRANGE = 16
let GRAYS = 6 * 16
let GRAYSRANGE = 16
let BROWNS = 4 * 16
let BROWNRANGE = 16
let YELLOWS = 256 - 32 + 7
let YELLOWRANGE = 1
let BLACK = 0
let WHITE = 256 - 47

// Automap colors
let BACKGROUND = BLACK
let YOURCOLORS = WHITE
let YOURRANGE = 0
let WALLCOLORS = REDS
let WALLRANGE = REDRANGE
let TSWALLCOLORS = GRAYS
let TSWALLRANGE = GRAYSRANGE
let FDWALLCOLORS = BROWNS
let FDWALLRANGE BROWNRANGE
let CDWALLCOLORS = YELLOWS
let CDWALLRANGE = YELLOWRANGE
let THINGCOLORS = GREENS
let THINGRANGE = GREENRANGE
let SECRETWALLCOLORS = WALLCOLORS
let SECREATWALLRANGE = WALLRANGE
let GRIDCOLORS = GRAYS + GRAYSRANGE / 2
let GRIDRANGE = 0
let XHAIRCOLORS = GRAYS

// drawing stuff
let FB = 0

let AM_PANDOWNKEY = doomdef.KEY_DOWNARROW
let AM_PANUPKEY = doomdef.KEY_UPARROW
let AM_PANRIGHTKEY = doomdef.KEY_RIGHTARROW
let AM_PANLEFTKEY = doomdef.KEY_LEFTARROW
let AM_ZOOMINKEY = '='
let AM_ZOOMOUTKEY = '-'
let AM_STARTKEY = doomdef.KEY_TAB
let AM_ENDKEY = doomdef.KEY_TAB
let AM_GOBIGKEY = '0'
let AM_FOLLOWKEY = 'f'
let AM_GRIDKEY = 'g'
let AM_MARKKEY = 'm'
let AM_CLEARMARKKEY = 'c'

let AM_NUMMARKPOINTS = 10

// scale on entry
let INITCALEMTOF = .2 * 
