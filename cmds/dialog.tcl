# Copyright: 2025 Roberto Calabrese a.k.a. Kicka
#
# This file is part of "Mustang", a GUI toolkit for Tcl/Tk 9.0 and later
# (https://github.com/robertocalabrese/Mustang).
#
# The author hereby grant permission to use, copy, modify, distribute,
# and license this software and its documentation for any purpose, provided
# that existing copyright notices are retained in all copies and that this
# notice is included verbatim in any distributions. No written agreement,
# license, or royalty fee is required for any of the authorized uses.
# Modifications to this software may be copyrighted by their authors
# and need not follow the licensing terms described here, provided that
# the new terms are clearly indicated on the first page of each file where
# they apply.
#
# IN NO EVENT SHALL THE AUTHOR OR DISTRIBUTORS BE LIABLE TO ANY PARTY
# FOR DIRECT, INDIRECT, SPECIAL, INCIDENTAL, OR CONSEQUENTIAL DAMAGES
# ARISING OUT OF THE USE OF THIS SOFTWARE, ITS DOCUMENTATION, OR ANY
# DERIVATIVES THEREOF, EVEN IF THE AUTHOR HAVE BEEN ADVISED OF THE
# POSSIBILITY OF SUCH DAMAGE.
#
# THE AUTHOR AND DISTRIBUTORS SPECIFICALLY DISCLAIM ANY WARRANTIES,
# INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY,
# FITNESS FOR A PARTICULAR PURPOSE, AND NON-INFRINGEMENT.  THIS SOFTWARE
# IS PROVIDED ON AN "AS IS" BASIS, AND THE AUTHOR AND DISTRIBUTORS HAVE
# NO OBLIGATION TO PROVIDE MAINTENANCE, SUPPORT, UPDATES, ENHANCEMENTS, OR
# MODIFICATIONS.
#
# GOVERNMENT USE: If you are acquiring this software on behalf of the
# U.S. government, the Government shall have only "Restricted Rights"
# in the software and related documentation as defined in the Federal
# Acquisition Regulations (FARs) in Clause 52.227.19 (c) (2).  If you
# are acquiring the software on behalf of the Department of Defense, the
# software shall be classified as "Commercial Computer Software" and the
# Government shall have only "Restricted Rights" as defined in Clause
# 252.227-7013 (c) (1) of DFARs.  Notwithstanding the foregoing, the
# author grant the U.S. Government and others acting in its behalf
# permission to use and distribute the software in accordance with the
# terms specified in this license.

# Symbols meanings that may be used by the command synopsis:
#
#   *option*             --> A mandatory parameter that must be substituted with a proper value.
#   **option**           --> The command name or a mandatory parameter that must be written verbatim.
#
#   ?*option*?           --> An optional parameter that must be substituted with a proper value.
#   ?**option**?         --> An optional parameter that must be written verbatim.
#
#   ?*option* *value*?   --> An optional 'key-value' parameter that must be substituted with proper values.
#   ?**option** *value*? --> An optional 'key-value' parameter where the former must be written verbatim and
#                            the latter must be substituted with a proper value.

# Symbols meanings that may be used by the command infos:
#
#   *text*               --> Italic.
#   **text**             --> Bold.
#   ***text***           --> Italic-bold
#
#   ## text              --> Title.
#   #### text            --> Chapter.
#   ###### text          --> Sub-chapter.
#
#   [text](https:\\...)  --> Link to an internet page.
#   [text](/wiki/...)    --> Link to another file in the wiki.
package provide ::ms::dialog 0.1

# Create the mustang **dialog** package.
namespace eval ::ms::dialog {}

# Create aliases for the mustang **dialog** command.
interp alias {} dialog {} ::ms::dialog::Command

## Command
#
# Replace the Tk **dialog** command.
#
# Where:
#
# args   Should be the arguments of the **dialog** command.
#
# Depending on the *action* provided, the return value/s may vary.
proc ::ms::dialog::Command { args } {
    # Get the caller information.
    set caller_info [info frame -1]

    # Synopsis:
    #

    # Safeguard.
    unset -nocomplain ::wait_for_the_user_choice

    # Get the current focus widget.
    set current_focus [_focus]

    # Get the parent toplevel.
    switch -- $current_focus {
        ""      { set parent_toplevel "." }
        default { set parent_toplevel [_winfo toplevel $current_focus] }
    }

    # Separate the 'action' from the actual 'args'.
    set action [lindex  $args 0]
    set args   [lremove $args 0]
    switch -- $action {
        colorchooser {
            # Check the number of arguments provided.
            switch -- [llength $args] {
                1   {
                    set color [lindex $args 0]

                    # Check that 'color' is a valid hexadecimal or textual color.
                    set hexadecimal [::ms::Check_Color $color invalid]
                    switch -- $hexadecimal {
                        invalid { ::ms::Error "Invalid color, '$color'." $caller_info }
                    }

                    # Trasform the hexadecimal provided into RGB channels [0,255].
                    set hexadecimal [string trimleft $hexadecimal "#"]
                    scan $hexadecimal "%02x%02x%02x" ::ms::data(colorchooser,red) \
                                                     ::ms::data(colorchooser,green) \
                                                     ::ms::data(colorchooser,blue);

                    # Transform the RGB channels [0,255] into HSB channels.
                    set HSB [::ms::RGB_HSB $::ms::data(colorchooser,red) \
                                           $::ms::data(colorchooser,green) \
                                           $::ms::data(colorchooser,blue)];

                    set hue        [ expr { round([lindex $HSB 0]) }]
                    set saturation [ expr { round([lindex $HSB 1]) }]
                    set brightness [ expr { round([lindex $HSB 2]) }]

                    # Check the HSB channels limits.
                    if { $hue < 0 } {
                        set ::ms::data(colorchooser,hue) [expr { 360-$hue }]
                    } elseif { $hue > 359 } {
                        set ::ms::data(colorchooser,hue) [expr { $hue-360 }]
                    } else {
                        set ::ms::data(colorchooser,hue) $hue
                    }

                    if { $saturation < 0 } {
                        set ::ms::data(colorchooser,saturation) 0
                    } elseif { $saturation > 100 } {
                        set ::ms::data(colorchooser,saturation) 100
                    } else {
                        set ::ms::data(colorchooser,saturation) $saturation
                    }

                    if { $brightness < 0 } {
                        set ::ms::data(colorchooser,brightness) 0
                    } elseif { $brightness > 100 } {
                        set ::ms::data(colorchooser,brightness) 100
                    } else {
                        set ::ms::data(colorchooser,brightness) $brightness
                    }

                    # Register the hexadecimal provided.
                    set ::ms::data(colorchooser,hexadecimal)       $hexadecimal
                    set ::ms::data(colorchooser,hexadecimal,start) $hexadecimal

                    # Set the bordercolor for the preview circle widget.
                    set ::ms::data(colorchooser,bordercolor) [::ms::Black_Or_White $hexadecimal]

                    # Launch the colorchooser window maker.
                    ::ms::dialog::colorchooser::WM $parent_toplevel

                    # Setting a local grab on the colorchooser window.
                    _grab .colorchooser

                    # Waiting for the '::wait_for_the_user_choice' setting.
                    vwait ::wait_for_the_user_choice

                    # Withdraw the colorchooser window.
                    _wm withdraw .colorchooser

                    # Release the grab.
                    _grab release .colorchooser

                    # Re-establish the original focus widget.
                    _focus -force $current_focus

                    # Check the user choice.
                    switch -- $::wait_for_the_user_choice {
                        cancel { return $::ms::data(colorchooser,hexadecimal,start) }
                        ok     { return $::ms::data(colorchooser,hexadecimal)       }
                    }
                }
                default { ::ms::Error "Invalid number of arguments." $caller_info }
            }
        }
        fontchooser {
            # Check the number of arguments provided.
            switch -- [llength $args] {
                1   {
                    set font [lindex $args 0]
                    if { $font ni [_font names] } {
                        ::ms::Error "Invalid font, '$font'." $caller_info
                    }

                    # Set the font 'families' list.
                    set ::ms::data(fontchooser,families) [lsort -dictionary -unique [_font families]]

                    # Set the font 'sizes' list
                    set ::ms::data(fontchooser,sizes) [list 6 7 8 9 10 11 12 14 16 18 20 22 24 26 28 32 36 48 72]

                    # Set the font 'previews' list (translated in the current language).
                    set ::ms::data(fontchooser,previews) [list [::msgcat::mc Lowercase] \
                                                               [::msgcat::mc Numbers] \
                                                               [::msgcat::mc Symbols] \
                                                               [::msgcat::mc Uppercase]];

                    # Set the font 'effects' list (translated in the current language).
                    set ::ms::data(fontchooser,effects) [list [::msgcat::mc Both] \
                                                              [::msgcat::mc None] \
                                                              [::msgcat::mc Strikeout] \
                                                              [::msgcat::mc Underline]];

                    # Set the font 'styles' list (translated in the current language).
                    set ::ms::data(fontchooser,styles) [list [::msgcat::mc Bold] \
                                                             [::msgcat::mc "Bold Italic"] \
                                                             [::msgcat::mc Italic] \
                                                             [::msgcat::mc Regular]];

                    # Check the maximum number of characters of the translated 'effects' list.
                    set maxlength 0
                    set index     0
                    while { $index < 4 } {
                        set length [string length [lindex $::ms::data(fontchooser,effects) $index]]

                        if { $length > $maxlength } {
                            set maxlength $length
                        }

                        incr index
                    }
                    set ::ms::data(fontchooser,effects,maxlength) $maxlength

                    # Check the maximum number of characters of the translated 'previews' list.
                    set maxlength 0
                    set index     0
                    while { $index < 4 } {
                        set length [string length [lindex $::ms::data(fontchooser,previews) $index]]

                        if { $length > $maxlength } {
                            set maxlength $length
                        }

                        incr index
                    }
                    set ::ms::data(fontchooser,previews,maxlength) $maxlength

                    # Check the maximum number of characters of the translated 'styles' list.
                    set maxlength 0
                    set index     0
                    while { $index < 4 } {
                        set length [string length [lindex $::ms::data(fontchooser,styles) $index]]

                        if { $length > $maxlength } {
                            set maxlength $length
                        }

                        incr index
                    }
                    set ::ms::data(fontchooser,styles,maxlength) $maxlength

                    # Retrieve the font data.
                    set fontdata  [_font configure $font]
                    set family    [lindex $fontdata 1]
                    set size      [lindex $fontdata 3]
                    set weight    [lindex $fontdata 5]
                    set slant     [lindex $fontdata 7]
                    set underline [lindex $fontdata 9]
                    set strikeout [lindex $fontdata 11]

                    # Set the preview font.
                    font create FontChooser_Preview     -family $family \
                                                    -overstrike $strikeout \
                                                          -size $size \
                                                         -slant $slant \
                                                     -underline $underline \
                                                        -weight $weight;

                    # Register the font data.
                    set ::ms::data(fontchooser,family) $family
                    set ::ms::data(fontchooser,size)   $size

                    switch -- $weight {
                        normal {
                            switch -- $slant {
                                roman  { set ::ms::data(fontchooser,style) [lindex $::ms::data(fontchooser,styles) 3] }
                                italic { set ::ms::data(fontchooser,style) [lindex $::ms::data(fontchooser,styles) 2] }
                            }
                        }
                        default {
                            switch -- $slant {
                                roman  { set ::ms::data(fontchooser,style) [lindex $::ms::data(fontchooser,styles) 0] }
                                italic { set ::ms::data(fontchooser,style) [lindex $::ms::data(fontchooser,styles) 1] }
                            }
                        }
                    }

                    switch -- [string cat $strikeout $underline] {
                        00  { set ::ms::data(fontchooser,effect) [lindex $::ms::data(fontchooser,effects) 1] }
                        01  { set ::ms::data(fontchooser,effect) [lindex $::ms::data(fontchooser,effects) 3] }
                        10  { set ::ms::data(fontchooser,effect) [lindex $::ms::data(fontchooser,effects) 2] }
                        11  { set ::ms::data(fontchooser,effect) [lindex $::ms::data(fontchooser,effects) 0] }
                    }

                    switch -- [info exists ::ms::data(fontchooser,preview_text)] {
                        0   {
                            set ::ms::data(fontchooser,preview_name) "Lowercase"
                            set ::ms::data(fontchooser,preview_text) "abcdefghijklmnopqrstuvwxyz"
                        }
                        1   {
                            switch -- $::ms::data(fontchooser,preview_text) {
                                "abcdefghijklmnopqrstuvwxyz" { set ::ms::data(fontchooser,preview_name) [lindex $::ms::data(fontchooser,previews) 0] }
                                "0123456789"                 { set ::ms::data(fontchooser,preview_name) [lindex $::ms::data(fontchooser,previews) 1] }
                                "!?@#$%&<>^_-+*:;,.="        { set ::ms::data(fontchooser,preview_name) [lindex $::ms::data(fontchooser,previews) 2] }
                                "ABCDEFGHIJKLMNOPQRSTUVWXYZ" { set ::ms::data(fontchooser,preview_name) [lindex $::ms::data(fontchooser,previews) 3] }
                            }
                        }
                    }

                    # Launch the font chooser window maker.
                    ::ms::dialog::fontchooser::WM $parent_toplevel

                    # Setting a local grab on the fontchooser window.
                    _grab .fontchooser

                    # Waiting for the '::wait_for_the_user_choice' setting.
                    vwait ::wait_for_the_user_choice

                    # Release the grab.
                    _grab release .fontchooser

                    # Destroy the font chooser window.
                    _destroy .fontchooser

                    # Re-establish the original focus widget.
                    _focus -force $current_focus
                }
            }
        }
        print   { set result [::ms::dialog::Print         $args] }
        modal   { set result [::ms::dialog::Modal         $args] }
        open    { set result [::ms::dialog::Open          $args] }
        save    { set result [::ms::dialog::Save          $args] }
        default { ::ms::Error "Invalid action, '$action'." $caller_info }
    }
}

## tk_dialog
#
# Create a modal dialog and wait for the user response.
#
# Where:
#
# w         Window to use for dialog top-level.
# title     Title to display in dialog's decorative frame.
# text      Message to display in dialog.
# bitmap    Bitmap to display in dialog (empty string means none).
# default   Index of button that is to display the default ring
#           (-1 means none).
# args      One or more strings to display in buttons across the
#           bottom of the dialog box.
#
# Depending on the *action* provided, the return value/s may vary.
proc ::tk_dialog { w title text bitmap default args } {
    variable ::tk::Priv

    # Check that $default was properly given
    if { [string is integer -strict $default] } {
        if { $default >= [llength $args] } {
            return -code error -errorcode {TK DIALOG BAD_DEFAULT} "default button index greater than number of buttons specified for tk_dialog"
        }
    } elseif { "" eq $default } {
        set default -1
    } else {
        set default [lsearch -exact $args $default]
    }

    set windowingsystem [tk windowingsystem]

    # 1. Create the top-level window and divide it into top
    # and bottom parts.

    destroy $w
    toplevel $w -class Dialog
    wm title $w $title
    wm iconname $w Dialog
    wm protocol $w WM_DELETE_WINDOW { }

    # Dialog boxes should be transient with respect to their parent,
    # so that they will always stay on top of their parent window.  However,
    # some window managers will create the window as withdrawn if the parent
    # window is withdrawn or iconified.  Combined with the grab we put on the
    # window, this can hang the entire application.  Therefore we only make
    # the dialog transient if the parent is viewable.
    #
    if { [winfo viewable [winfo toplevel [winfo parent $w]]] } {
        wm transient $w [winfo toplevel [winfo parent $w]]
    }

    if { $windowingsystem eq "aqua" } {
        ::tk::unsupported::MacWindowStyle style $w moveableModal {}
    } elseif {$windowingsystem eq "x11"} {
        wm attributes $w -type dialog
    }

    frame $w.bot
    frame $w.top

    if { $windowingsystem eq "x11" } {
        $w.bot configure -relief raised -bd 1
        $w.top configure -relief raised -bd 1
    }

    pack $w.bot -side bottom -fill both
    pack $w.top -side top -fill both -expand 1
    grid anchor $w.bot center

    # 2. Fill the top part with bitmap and message (use the option
    # database for -wraplength and -font so that they can be
    # overridden by the caller).

    option add *Dialog.msg.wrapLength 3i widgetDefault
    option add *Dialog.msg.font TkCaptionFont widgetDefault

    label $w.msg -justify left -text $text
    pack $w.msg -in $w.top -side right -expand 1 -fill both -padx 3m -pady 3m
    if { $bitmap ne "" } {
        if { $windowingsystem eq "aqua" && $bitmap eq "error" } {
            set bitmap "stop"
        }

        label $w.bitmap -bitmap $bitmap
        pack $w.bitmap -in $w.top -side left -padx 3m -pady 3m
    }

    # 3. Create a row of buttons at the bottom of the dialog.

    set i 0
    foreach but $args {
        button $w.button$i -text $but -command [list set ::tk::Priv(button) $i]
        if { $i == $default } {
            $w.button$i configure -default active
        } else {
            $w.button$i configure -default normal
        }

        grid $w.button$i -in $w.bot -column $i -row 0 -sticky ew -padx 7.5p -pady 3p
        grid columnconfigure $w.bot $i

        # We boost the size of some Mac buttons for l&f
        if { $windowingsystem eq "aqua" } {
            set tmp [string tolower $but]
            if { $tmp eq "ok" || $tmp eq "cancel" } {
                grid columnconfigure $w.bot $i -minsize 90
            }

            grid configure $w.button$i -pady 7
        }
        incr i
    }

    # 4. Create a binding for <Return> on the dialog if there is a
    # default button.
    # Convention also dictates that if the keyboard focus moves among the
    # the buttons that the <Return> binding affects the button with the focus.

    if { $default >= 0 } {
        bind $w <Return> [list $w.button$default invoke]
    }

    bind $w <<PrevWindow>> [list bind $w <Return> {[tk_focusPrev %W] invoke}]
    bind $w <<NextWindow>> [list bind $w <Return> {[tk_focusNext %W] invoke}]

    # 5. Create a <Destroy> binding for the window that sets the
    # button variable to -1;  this is needed in case something happens
    # that destroys the window, such as its parent window being destroyed.

    bind $w <Destroy> {set ::tk::Priv(button) -1}

    # 6. Withdraw the window, then update all the geometry information
    # so we know how big it wants to be, then center the window in the
    # display (Motif style) and de-iconify it.

    ::tk::PlaceWindow $w
    tkwait visibility $w

    # 7. Set a grab and claim the focus too.

    if { $default >= 0 } {
        set focus $w.button$default
    } else {
        set focus $w
    }

    tk::SetFocusGrab $w $focus

    # 8. Wait for the user to respond, then restore the focus and
    # return the index of the selected button.  Restore the focus
    # before deleting the window, since otherwise the window manager
    # may take the focus away so we can't redirect it.  Finally,
    # restore any grab that was in effect.

    vwait ::tk::Priv(button)

    catch {
        # It's possible that the window has already been destroyed,
        # hence this "catch".  Delete the Destroy handler so that
        # Priv(button) doesn't get reset by it.

        bind $w <Destroy> {}
    }

    tk::RestoreFocusGrab $w $focus

    return $Priv(button)
}

#*EOF*