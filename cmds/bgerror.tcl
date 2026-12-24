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
package provide ::ms::bgerror 0.1

# Create the mustang **bgerror** package.
namespace eval ::ms::bgerror {}

# Rename the original Tk **bgerror** command.
rename bgerror _bgerror

# Create an alias for the mustang **bgerror** command.
interp alias {} bgerror {} ::ms::bgerror::Command

## Command
#
# Replace the Tk **bgerror** command.
#
# Where:
#
# message   Should be the error message.
#
# flag      Optional, should be used only internally.
#
# Depending on the user *iteraction* with the bgerror window, the return value may vary.
proc ::ms::bgerror::Command { message { flag 1 } } {
    # Safeguard.
    unset -nocomplain ::wait_for_user_response

    # On Aqua we cannot display the dialog if the background error occurs in an idle task
    # being processed inside of [NSView drawRect]. In that case we post the dialog as an
    # after task instead.
    set info $::errorInfo
    set windowingsystem [tk windowingsystem]
    switch -- $windowingsystem {
        aqua {
            switch -- $flag {
                1   {
                    set ::errorInfo $info
                    after 500 [list ::ms::bgerror "$message" 0]

                    return ""
                }
            }
        }
    }

    # Initialize the displayed error.
    set displayed_error ""

    # Truncate the message if it is too wide (>45 characters) or too tall (>5 lines).
    # Truncation occurs at the first point at which one of those conditions is met.
    # No trailing newline.
    set lines 0
    foreach line [split $message \n] {
        set length   [string length $line]
        set new_line [string range  $line 0 42]

        if { $lines > 4 } {
            # No more lines.  Append to previous line.
            append displayed_error " ..."
            break
        }

        if { $length > 45 } {
            append displayed_error [string cat $newline "..."]
            break
        }

        if { ($lines > 3) && ($length > 41) } {
            append displayed_error [string cat $newline "..."]
            break
        } elseif { $lines > 3 } {
            # Last line, but no break or newline.
            # Room to add 4 chars.
            append displayed_error "${line}"
        } else {
            append displayed_error "${line}\n"
        }

        incr lines
    }
    set displayed_error [string trim $displayed_error]

    # 1. Create the top-level window and divide it into top
    # and bottom parts.

    destroy .bgerrorDialog
    toplevel .bgerrorDialog -class ErrorDialog

    # Setting the toplevel attributes.
    switch -- $windowingsystem {
        aqua { ::tk::unsupported::MacWindowStyle style .bgerrorDialog moveableAlert {} }
        x11  { wm attributes .bgerrorDialog -type dialog }
    }

    wm withdraw .bgerrorDialog
    wm iconname .bgerrorDialog ErrorDialog
    wm protocol .bgerrorDialog WM_DELETE_WINDOW [::ms::bgerror::Button destroy]
    wm title    .bgerrorDialog [::msgcat::mc "Application Error"]

    # Create the top and bottom frames.
    ::ttk::frame .bgerrorDialog.top
    ::ttk::frame .bgerrorDialog.bottom

    # Create the detail widgets.
    ::ttk::frame .bgerrorDialog.top.info

    try {
        text .bgerrorDialog.top.info.text -rows 10 -wrap char -scrollbar y
    } on error {} {
        text .bgerrorDialog.top.info.text -setgrid 0 -height 10 -wrap char -yscrollcommand [list .bgerrorDialog.top.info.y set]

        switch -- $windowingsystem {
            aqua { .bgerrorDialog.top.info.text configure -width 40 }
        }

        ::ttk::scrollbar .bgerrorDialog.top.info.y -command [list .bgerrorDialog.top.info.text yview]

        pack .bgerrorDialog.top.info.y -side right -fill y
    } on ok {} {
        switch -- $windowingsystem {
            aqua { .bgerrorDialog.top.info.text configure -columns 40 }
        }
    }

    pack .bgerrorDialog.bottom -fill both \
                               -side bottom;

    pack .bgerrorDialog.top -expand true \
                              -fill both \
                              -side top;

    pack .bgerrorDialog.top.info.text -expand true \
                                        -fill both \
                                        -side left;

    .bgerrorDialog.top.info.text insert 0.0 [string cat $err "\n" $info]
    .bgerrorDialog.top.info.text mark set insert 0.0
    .bgerrorDialog.top.info.text configure -state disabled

    bind .bgerrorDialog.top.info.text <Button-1> { focus %W }

    # 2. Fill the top part with image and message

    # Set the wraplength value of the label message as the width of the screen minus the width of the icon,
    # padding and a fudge factor for the window manager decorations and aesthetics.
    set wraplength [expr { [winfo screenwidth .bgerrorDialog]-[winfo pixels .bgerrorDialog 9m]-60 }]

    ::ttk::label .bgerrorDialog.top.msg    -justify left \
                                              -text [::msgcat::mc "Error: %1\$s" $displayedErr] \
                                        -wraplength $wraplength;

    ::ttk::label .bgerrorDialog.top.image -image $::ms::svg(error)

    grid .bgerrorDialog.top.image -padx [list 3m 3m] \
                                  -pady [list 3m 3m] \
                                   -row 0;

    grid .bgerrorDialog.top.msg   -padx [list 3m 3m] \
                                  -pady [list 3m 3m] \
                                   -row 0;

    grid configure .bgerrorDialog.top.image -sticky ne

    grid configure .bgerrorDialog.top.msg   -padx [list 0 3m] \
                                          -sticky nsw;

    grid rowconfigure    .bgerrorDialog.top 1 -weight 1
    grid columnconfigure .bgerrorDialog.top 1 -weight 1

    # 3. Create a row of buttons at the bottom of the dialog.

    ::ttk::button .bgerrorDialog.bottom.ok -command [list ::ms::bgerror::Button ok] \
                                           -default active \
                                              -text [::msgcat::mc ok];

    ::ttk::button .bgerrorDialog.bottom.skip -command [list ::ms::bgerror::Button skip] \
                                             -default normal \
                                                -text [::msgcat::mc "Skip Messages"];

    ::ttk::button .bgerrorDialog.bottom.detail -command [::ms::bgerror::Details] \
                                               -default normal \
                                                  -text [::msgcat::mc "Details >>"];

    grid .bgerrorDialog.bottom.ok -column 0 \
                                    -padx [list 7.5p 7.5p] \
                                     -row 0 \
                                  -sticky ew;

    grid .bgerrorDialog.bottom.skip -column 1 \
                                      -padx [list 7.5p 7.5p] \
                                       -row 0 \
                                    -sticky ew;

    grid .bgerrorDialog.bottom.detail -column 2 \
                                        -padx [list 7.5p 7.5p] \
                                         -row 0 \
                                      -sticky ew;

    grid columnconfigure .bgerrorDialog.bottom [list 0 1 2] -weight 1

    # We boost the size of some Mac buttons for look and feel.
    switch -- $windowingsystem {
        aqua {
            grid columnconfigure .bgerrorDialog.bottom [list 0 1] -minsize 90

            grid configure .bgerrorDialog.bottom.ok      -pady [list 7 7]
            grid configure .bgerrorDialog.bottom.skip    -pady [list 7 7]
            grid configure .bgerrorDialog.bottom.details -pady [list 7 7]
        }
    }

    bind .bgerrorDialog               <Return>  [list ::ms::bgerror::Button ok]
    bind .bgerrorDialog               <Escape>  [list ::ms::bgerror::Button skip]
    bind .bgerrorDialog               <Destroy> [list ::ms::bgerror::Button destroy]
    bind .bgerrorDialog.bottom.detail <Return>  [::ms::bgerror::Details]

    # 4. Withdraw the window, then update all the geometry information
    # so we know how big it wants to be, then center the window in the
    # display (Motif style) and de-iconify it.

    ::tk::PlaceWindow .bgerrorDialog

    # 5. Set a grab and claim the focus too.

    set previous_focus       [focus]
    set previous_grab_window [grab current .bgerrorDialog]

    switch -- [winfo exists $previous_grab_window] {
        1   {
            set previous_grab_status [grab status $previous_grab_window]

            grab release $previous_grab_window
        }
    }

    # Set a local grab on the bgerror window.
    grab .bgerrorDialog

    # Focus the 'Ok' button.
    focus .bgerrorDialog.bottom.ok

    # 6. Ensure that we are topmost.

    raise .bgerrorDialog

    switch -- $windowingsystem {
        win32 {
            # Place it topmost if we aren't at the top of the stacking
            # order to ensure that it's seen
            if { [lindex [wm stackorder .] end] ne ".bgerrorDialog" } {
                wm attributes .bgerrorDialog -topmost 1
            }
        }
    }

    # 7. Wait for the user to respond, then restore the focus and
    # return the index of the selected button.  Restore the focus
    # before deleting the window, since otherwise the window manager
    # may take the focus away so we can't redirect it.  Finally,
    # restore any grab that was in effect.

    vwait ::wait_for_user_response

    # Release the grab.
    grab release .bgerrorDialog

    # Destroy the bgerror window.
    destroy .bgerrorDialog

    switch -- [winfo exists $previous_grab_window] {
        1   {
            switch -- [winfo ismapped $previous_grab_window] {
                1   {
                    switch -- $previous_grab_status {
                        global  { _grab -global $previous_grab_window }
                        local   { _grab $previous_grab_window }
                    }
                }
            }
        }
    }

    # Focus the previous widget that was in focus before the bgerror window showed up.
    focus $previous_focus

    # Check the user response.
    switch -- $::wait_for_user_response {
        skip    { return -code break }
        default { return 0 }
    }
}

# Button
#
# Manages the 'ok' and 'skip' buttons.
#
# It doesn't return anything.
proc ::ms::bgerror::Button { response } {
    set ::wait_for_user_response $response

    return ""
}

proc ::ms::bgerror::Details {} {
    set w .bgerrorDialog
    set caption [option get $w.function text {}]
    set command [option get $w.function command {}]
    if {($caption eq "") || ($command eq "")} {
    grid forget $w.function
    }
    lappend command [$w.top.info.text get 1.0 end-1c]
    $w.function configure -text $caption -command $command
    grid $w.top.info - -sticky nsew -padx 3m -pady 3m
}

#proc ::tk::dialog::error::SaveToLog {text} {
#    if {$::tcl_platform(platform) eq "windows"} {
#    set allFiles *.*
#    } else {
#    set allFiles *
#    }
#    set types [list \
#        [list [mc "Log Files"] .log]      \
#        [list [mc "Text Files"] .txt]     \
#        [list [mc "All Files"] $allFiles] \
#        ]
#    set filename [tk_getSaveFile -title [mc "Select Log File"] \
#        -filetypes $types -defaultextension .log -parent .bgerrorDialog]
#    if {$filename ne {}} {
#    set f [open $filename w]
#    puts -nonewline $f $text
#    close $f
#    }
#    return
#}

# .bgerrorDialog.$which state {active selected focus}

namespace eval :: {
    # Remove the import of the '::tk::dialog::error::bgerror' procedure.
    namespace forget ::tk::dialog::error::bgerror
}

# Remove the '::tk::dialog::error' namespace completely.
try {
    namespace delete ::tk::dialog::error
} on error {} {
    # Do nothing.
}

#*EOF*