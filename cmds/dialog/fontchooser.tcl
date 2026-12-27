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
package provide ::ms::dialog::fontchooser 0.1

# Create the mustang **fontchooser** package.
namespace eval ::ms::dialog::fontchooser {
    set ::ms::data(fontchooser,families)   [lsort -dictionary -unique [_font families]]
    set ::ms::data(fontchooser,preview)    "AaBbYyZz01"
    set ::ms::data(fontchooser,sizes)      [list 6 7 8 9 10 11 12 14 16 18 20 22 24 26 28 32 36 48 72 96]
    set ::ms::data(fontchooser,overstrike) 0
    set ::ms::data(fontchooser,styles)     [list [::msgcat::mc Bold] \
                                                 [::msgcat::mc "Bold Italic"] \
                                                 [::msgcat::mc Italic] \
                                                 [::msgcat::mc Regular]];
    set ::ms::data(fontchooser,underline)  0
}

#####################################
##                                 ##
##     FONT CHOOSER PROCEDURES     ##
##                                 ##
#####################################

## WM
#
# Construct the font chooser window.
#
# It doesn't return anything.
proc ::ms::dialog::fontchooser::WM { parent_toplevel } {
    # Note: We will implement an Hide/Show strategy.

    # Check if the 'fontchooser' window was already created.
    switch -- [_winfo exists .fontchooser] {
        0   {
            # Create the 'fontchooser' window.
            toplevel .fontchooser     -class Toplevel \
                                      -cmenu {} \
                                     -height 0 \
                                    -padding [list 2] \
                                      -style Toplevel \
                                  -takefocus 0 \
                                      -title "Choose a font" \
                                      -width 0;

            # Check the windowing system.
            switch -- $::ms::data(windowingsystem) {
                aqua { ::tk::unsupported::MacWindowStyle style .fontchooser moveableModal {} }
                x11  { _wm attributes .fontchooser -type dialog }
            }

            _wm attributes .fontchooser -topmost 1
            _wm group      .fontchooser $parent_toplevel
            _wm transient  .fontchooser $parent_toplevel
            _wm resizable  .fontchooser 0 0
            _wm protocol   .fontchooser WM_DELETE_WINDOW [list ::ms::dialog::fontchooser::Button "cancel"]
            _wm withdraw   .fontchooser

            #########################################
            ##                                     ##
            ##     ADD THE FONTCHOOSER WIDGETS     ##
            ##                                     ##
            #########################################

            frame .fontchooser.family      -class Frame \
                                           -cmenu {} \
                                          -height 0 \
                                         -padding [list 0] \
                                          -relief flat \
                                      -scrollable false \
                                       -takefocus 0 \
                                           -width 0;

            label .fontchooser.family.title       -anchor w \
                                               -charwidth 5 \
                                                   -class TLabel \
                                                   -cmenu {} \
                                                -compound none \
                                                    -font NormalFont \
                                                   -image {} \
                                                 -justify left \
                                                 -padding [list 0 0] \
                                                  -relief flat \
                                                   -state normal \
                                                   -style TLabel \
                                               -takefocus 0 \
                                                    -text "Font:" \
                                            -textvariable {} \
                                               -underline -1 \
                                              -wraplength 0;

            entry .fontchooser.family.value       -charwidth 30 \
                                                      -class TEntry \
                                                      -cmenu {} \
                                                   -datatype alpha \
                                            -exportselection 1 \
                                                       -font NormalFont \
                                                    -justify left \
                                                  -maxlength disabled \
                                                    -padding [list 1p 3p 6p 3p] \
                                                -placeholder "" \
                                                       -show {} \
                                                      -state normal \
                                                      -style TEntry \
                                                  -takefocus 1;

            listbox .fontchooser.family.list     -activestyle underline \
                                                       -class Listbox \
                                                       -cmenu {} \
                                                     -columns 30 \
                                             -exportselection 1 \
                                                        -font NormalFont \
                                                     -justify left \
                                                      -relief flat \
                                                        -rows 7 \
                                                   -scrollbar y \
                                                  -selectmode single \
                                                     -setgrid 0 \
                                                       -state normal \
                                                       -style Listbox \
                                                   -takefocus 1 \
                                                      -values $::ms::data(fontchooser,families);

            frame .fontchooser.style      -class Frame \
                                          -cmenu {} \
                                         -height 0 \
                                        -padding [list 0] \
                                         -relief flat \
                                     -scrollable false \
                                      -takefocus 0 \
                                          -width 0;

            label .fontchooser.style.title       -anchor w \
                                              -charwidth 15 \
                                                  -class TLabel \
                                                  -cmenu {} \
                                               -compound none \
                                                   -font NormalFont \
                                                  -image {} \
                                                -justify left \
                                                -padding [list 0 0] \
                                                 -relief flat \
                                                  -state normal \
                                                  -style TLabel \
                                              -takefocus 0 \
                                                   -text "Style:" \
                                           -textvariable {} \
                                              -underline -1 \
                                             -wraplength 0;

            entry .fontchooser.style.value       -charwidth 15 \
                                                     -class TEntry \
                                                     -cmenu {} \
                                                  -datatype alpha \
                                           -exportselection 1 \
                                                      -font NormalFont \
                                                   -justify left \
                                                 -maxlength disabled \
                                                   -padding [list 1p 3p 6p 3p] \
                                               -placeholder "" \
                                                      -show {} \
                                                     -state normal \
                                                     -style TEntry \
                                                 -takefocus 1;

            listbox .fontchooser.style.list     -activestyle underline \
                                                      -class Listbox \
                                                      -cmenu {} \
                                                    -columns 15 \
                                            -exportselection 1 \
                                                       -font NormalFont \
                                                    -justify left \
                                                     -relief flat \
                                                       -rows 7 \
                                                  -scrollbar none \
                                                 -selectmode single \
                                                    -setgrid 0 \
                                                      -state normal \
                                                      -style Listbox \
                                                  -takefocus 1 \
                                                     -values $::ms::data(fontchooser,styles);

            frame .fontchooser.size      -class Frame \
                                         -cmenu {} \
                                        -height 0 \
                                       -padding [list 0] \
                                        -relief flat \
                                    -scrollable false \
                                     -takefocus 0 \
                                         -width 0;

            label .fontchooser.size.title       -anchor w \
                                             -charwidth 4 \
                                                 -class TLabel \
                                                 -cmenu {} \
                                              -compound none \
                                                  -font NormalFont \
                                                 -image {} \
                                               -justify left \
                                               -padding [list 0 0] \
                                                -relief flat \
                                                 -state normal \
                                                 -style TLabel \
                                             -takefocus 0 \
                                                  -text "Size:" \
                                          -textvariable {} \
                                             -underline -1 \
                                            -wraplength 0;

            entry .fontchooser.size.value       -charwidth 2 \
                                                    -class TEntry \
                                                    -cmenu {} \
                                                 -datatype posinteger \
                                          -exportselection 1 \
                                                     -font NormalFont \
                                                     -from 0 \
                                                  -justify left \
                                                -maxlength enabled \
                                                  -padding [list 1p 3p 6p 3p] \
                                              -placeholder "" \
                                                     -show {} \
                                                    -state normal \
                                                    -style TEntry \
                                                -takefocus 1 \
                                                       -to 96;

            listbox .fontchooser.size.list     -activestyle underline \
                                                     -class Listbox \
                                                     -cmenu {} \
                                                   -columns 3 \
                                           -exportselection 1 \
                                                      -font NormalFont \
                                                   -justify left \
                                                    -relief flat \
                                                      -rows 7 \
                                                 -scrollbar y \
                                                -selectmode single \
                                                   -setgrid 0 \
                                                     -state normal \
                                                     -style Listbox \
                                                 -takefocus 1 \
                                                    -values $::ms::data(fontchooser,sizes);

            button .fontchooser.ok_button  -charwidth 8 \
                                               -class TButton \
                                             -command [list ::ms::dialog::fontchooser::Button "ok"] \
                                            -compound none \
                                             -default normal \
                                                -font NormalFont \
                                               -image {} \
                                             -padding [list 2p 4p 2p 4p] \
                                               -state normal \
                                               -style TButton \
                                           -takefocus 1 \
                                                -text "Ok" \
                                           -underline -1;

            button .fontchooser.cancel_button  -charwidth 8 \
                                                   -class TButton \
                                                 -command [list ::ms::dialog::fontchooser::Button "cancel"] \
                                                -compound none \
                                                 -default normal \
                                                    -font NormalFont \
                                                   -image {} \
                                                 -padding [list 2p 4p 2p 4p] \
                                                   -state normal \
                                                   -style TButton \
                                               -takefocus 1 \
                                                    -text "Cancel" \
                                               -underline -1;

            labelframe .fontchooser.effects     -anchor w \
                                                 -class TLabelframe \
                                                 -cmenu {} \
                                              -compound none \
                                                  -font NormalFont \
                                                -height 100p \
                                                 -image {} \
                                               -padding [list 0] \
                                                -relief flat \
                                            -scrollable false \
                                                 -state normal \
                                                 -style TLabelframe \
                                             -takefocus 0 \
                                                  -text "Effects:" \
                                                 -width 0;

            checkbutton .fontchooser.effects.overstrike  -charwidth 0 \
                                                             -class TCheckbutton \
                                                             -cmenu {} \
                                                           -command [list ::ms::dialog::fontchooser::Update_Effects_Preview] \
                                                              -font NormalFont \
                                                             -image {} \
                                                           -justify left \
                                                          -offvalue 0 \
                                                           -onvalue 1 \
                                                           -padding [list 0] \
                                                             -state normal \
                                                             -style TCheckbutton \
                                                         -takefocus 1 \
                                                              -text "Strikeout" \
                                                          -variable ::ms::data(fontchooser,overstrike) \
                                                        -wraplength 0;

            checkbutton .fontchooser.effects.underline  -charwidth 0 \
                                                            -class TCheckbutton \
                                                            -cmenu {} \
                                                          -command [list ::ms::dialog::fontchooser::Update_Effects_Preview] \
                                                             -font NormalFont \
                                                            -image {} \
                                                          -justify left \
                                                         -offvalue 0 \
                                                          -onvalue 1 \
                                                          -padding [list 0] \
                                                            -state normal \
                                                            -style TCheckbutton \
                                                        -takefocus 1 \
                                                             -text "Underline" \
                                                         -variable ::ms::data(fontchooser,underline) \
                                                       -wraplength 0;

            labelframe .fontchooser.preview     -anchor w \
                                                 -class TLabelframe \
                                                 -cmenu {} \
                                              -compound none \
                                                  -font NormalFont \
                                                -height 100p \
                                                 -image {} \
                                               -padding [list 0] \
                                                -relief flat \
                                            -scrollable false \
                                                 -state normal \
                                                 -style TLabelframe \
                                             -takefocus 0 \
                                                  -text "Preview:" \
                                                 -width 0;

            label .fontchooser.preview.text       -anchor center \
                                               -charwidth 6 \
                                                   -class TLabel \
                                                   -cmenu {} \
                                                -compound none \
                                                    -font FontChooser_Preview \
                                                   -image {} \
                                                 -justify left \
                                                 -padding [list 0 0] \
                                                  -relief flat \
                                                   -state normal \
                                                   -style TLabel \
                                               -takefocus 0 \
                                                    -text $::ms::data(fontchooser,preview) \
                                            -textvariable {} \
                                               -underline -1 \
                                              -wraplength 0;

            #######################################################
            ##                                                   ##
            ##     PACK/GRID THE FONT CHOOSER WINDOW WIDGETS     ##
            ##                                                   ##
            #######################################################

            # Pack
            pack .fontchooser.family.title -side top  -fill x
            pack .fontchooser.family.value -side top  -fill x
            pack .fontchooser.family.list  -side left -fill both -expand yes -pady [list 2p 0] -anchor nw

            pack .fontchooser.style.title -side top  -fill x
            pack .fontchooser.style.value -side top  -fill x
            pack .fontchooser.style.list  -side left -fill both -expand yes -pady [list 2p 0] -anchor nw

            pack .fontchooser.size.title -side top  -fill x
            pack .fontchooser.size.value -side top  -fill x
            pack .fontchooser.size.list  -side left -fill both -expand yes -pady [list 2p 0] -anchor nw

            pack .fontchooser.effects.overstrike -side top -anchor w -padx [list 10p 0p] -pady [list 20p 10p]
            pack .fontchooser.effects.underline  -side top -anchor w -padx [list 10p 0p] -pady [list 10p 20p]

            # Place
            place .fontchooser.preview.text     -anchor center \
                                            -bordermode outside \
                                             -relheight 0.90 \
                                              -relwidth 0.90 \
                                                  -relx 0.5 \
                                                  -rely 0.5;

            # Grid
            grid .fontchooser.family     -row 0 \
                                      -column 0 \
                                        -padx [list 5p 0] \
                                     -rowspan 6 \
                                      -sticky news;

            grid .fontchooser.style     -row 0 \
                                     -column 1 \
                                       -padx [list 15p 15p] \
                                    -rowspan 6 \
                                     -sticky news;

            grid .fontchooser.size     -row 0 \
                                    -column 2 \
                                      -padx [list 0 15p] \
                                   -rowspan 6 \
                                    -sticky news;

            grid .fontchooser.ok_button    -row 0 \
                                        -column 3 \
                                          -padx [list 0  5p] \
                                          -pady [list 5p 0] \
                                        -sticky ne;

            grid .fontchooser.cancel_button    -row 1 \
                                            -column 3 \
                                              -padx [list 5p 5p] \
                                            -sticky ne;

            grid .fontchooser.effects    -row 7 \
                                      -column 0 \
                                        -padx [list 5p  0] \
                                        -pady [list 20p 5p] \
                                      -sticky news;

            grid .fontchooser.preview        -row 7 \
                                          -column 1 \
                                      -columnspan 2 \
                                            -padx [list 15p 15p] \
                                            -pady [list 20p 5p] \
                                          -sticky news;

            grid rowconfigure    .fontchooser [list 0 1 2 3 4 5 6 7] -weight 1
            grid columnconfigure .fontchooser [list 0 1 2 3] -weight 1

            ######################
            ##                  ##
            ##     BINDINGS     ##
            ##                  ##
            ######################

            _bind .fontchooser.family.list.listbox <<ListboxSelect>> [list ::ms::dialog::fontchooser::Update_Entry .fontchooser.family.list]
            _bind .fontchooser.style.list          <<ListboxSelect>> [list ::ms::dialog::fontchooser::Update_Entry .fontchooser.style.list]
            _bind .fontchooser.size.list.listbox   <<ListboxSelect>> [list ::ms::dialog::fontchooser::Update_Entry .fontchooser.size.list]

            ## ButtonPress-1
            #.fontchooser.colorbox bind colorbox <ButtonPress-1> [list ::ms::dialog::color::Drag circle %y %x]
            #.fontchooser.colorbox bind colorbox <B1-Motion>     [list ::ms::dialog::color::Drag circle %y %x]

            #.fontchooser.hue_bar bind hue_bar <ButtonPress-1> [list ::ms::dialog::color::Drag triangle %y]
            #.fontchooser.hue_bar bind hue_bar <B1-Motion>     [list ::ms::dialog::color::Drag triangle %y]

            #.fontchooser.triangle_marker_trough bind triangle_marker <ButtonPress-1> [list ::ms::dialog::color::Drag triangle %y]
            #.fontchooser.triangle_marker_trough bind triangle_marker <B1-Motion>     [list ::ms::dialog::color::Drag triangle %y]

            #_bind .fontchooser.triangle_marker_trough <ButtonPress-1> [list ::ms::dialog::color::Drag triangle %y]
            #_bind .fontchooser.triangle_marker_trough <B1-Motion>     [list ::ms::dialog::color::Drag triangle %y]

            ## MouseWheel
            #_bind .fontchooser.colorbox <MouseWheel>         [list ::ms::dialog::color::MouseWheel %D 1]
            #_bind .fontchooser.colorbox <Control-MouseWheel> [list ::ms::dialog::color::MouseWheel %D 5]

            #_bind .fontchooser.hue_bar <MouseWheel>         [list ::ms::dialog::color::MouseWheel %D 1]
            #_bind .fontchooser.hue_bar <Control-MouseWheel> [list ::ms::dialog::color::MouseWheel %D 5]

            #_bind .fontchooser.triangle_marker_trough <MouseWheel>         [list ::ms::dialog::color::MouseWheel %D 1]
            #_bind .fontchooser.triangle_marker_trough <Control-MouseWheel> [list ::ms::dialog::color::MouseWheel %D 5]
        }
    }

    # Display the values.
    ::ms::dialog::fontchooser::Display_Values

    # Add the entries commands.
    .fontchooser.family.value configure -command [list ::ms::dialog::fontchooser::Update_Family_Preview]
    .fontchooser.style.value  configure -command [list ::ms::dialog::fontchooser::Update_Style_Preview]
    .fontchooser.size.value   configure -command [list ::ms::dialog::fontchooser::Update_Size_Preview]

    update idletasks

    # Raise the 'fontchooser' window.
    _wm deiconify .fontchooser
    _raise .fontchooser

    # Check the windowing system.
    switch -- $::ms::data(windowingsystem) {
        win32 {
            # Ensure that the fontchooser window is the topmost window.
            if { [lindex [_wm stackorder .] end] ne ".fontchooser" } {
                _wm attributes .fontchooser -topmost 1
            }
        }
    }

    # Set the focus on the Ok button.
    _focus -force .fontchooser.ok_button

    return ""

    #after 2000 [list .fontchooser.family.list configure -values [list Pippo Caio Sempronio Roberto Dario Luca Felice Lidia Vittoria Marianna Luisa]]

    #after 4000 [list .fontchooser.family.list selection set [list 1 3 5 7]]
    #after 5000 [list .fontchooser.family.list insert 3 Giacomo Marco Giulio Giorgio]
    #after 6000 [list .fontchooser.family.list delete [list 1 7]]
}

###############################
##                           ##
##     EVENTS PROCEDURES     ##
##                           ##
###############################

# Button
#
# Manages the 'cancel' and 'ok' buttons.
#
# It doesn't return anything.
proc ::ms::dialog::fontchooser::Button { response } {
    set ::wait_for_the_user_choice $response

    return ""
}

#################################
##                             ##
##     INTERNAL PROCEDURES     ##
##                             ##
#################################

## Update_Family_Preview
#
# Update the font family preview.
#
# Where:
#
# w        Should be the widget's real address involved.
#
# family   Should be the family name provided by the user.
#
# It doesn't return anything.
proc ::ms::dialog::fontchooser::Update_Family_Preview { w family } {
    # Check the font 'family' provided.
    set index [lsearch -exact -nocase $::ms::data(fontchooser,families) $family]
    switch -- $index {
        -1  {
            # Reject the font 'family' provided, and put back the previous value.
            .fontchooser.family.value set $::ms::data(fontchooser,family)
        }
        default {
            # Update the font 'family' listbox.
            .fontchooser.family.list selection set $index

            # Correct the 'family' name case.
            .fontchooser.family.value set [lindex $::ms::data(fontchooser,families) $index]

            # Register the font 'family'.
            set ::ms::data(fontchooser,family) $family

            # Update the 'FontChooser_Preview' font family.
            font configure FontChooser_Preview -family $::ms::data(fontchooser,family)
        }
    }

    return ""
}

## Update_Style_Preview
#
# Update the font style preview.
#
# Where:
#
# w       Should be the widget's real address involved.
#
# style   Should be the style provided by the user.
#
# It doesn't return anything.
proc ::ms::dialog::fontchooser::Update_Style_Preview { w style } {
    # Get the translation of the styles available.
    set Bold       [lindex $::ms::data(fontchooser,styles) 0]
    set BoldItalic [lindex $::ms::data(fontchooser,styles) 1]
    set Italic     [lindex $::ms::data(fontchooser,styles) 2]
    set Regular    [lindex $::ms::data(fontchooser,styles) 3]

    # Check the font 'style' provided.
    set style [string tolower $style]
    if { $style eq [string tolower $Bold] } {
        # Register the font 'style'.
        set ::ms::data(fontchooser,style) $Bold

        # Update the 'FontChooser_Preview' font styles.
        font configure FontChooser_Preview  -slant roman \
                                           -weight bold;
    } elseif { $style eq [string tolower $BoldItalic] } {
        # Register the font 'style'.
        set ::ms::data(fontchooser,style) $BoldItalic

        # Update the 'FontChooser_Preview' font styles.
        font configure FontChooser_Preview  -slant italic \
                                           -weight bold;
    } elseif { $style eq [string tolower $Italic] } {
        # Register the font 'style'.
        set ::ms::data(fontchooser,style) $Italic

        # Update the 'FontChooser_Preview' font styles.
        font configure FontChooser_Preview  -slant italic \
                                           -weight normal;
    } elseif { $style eq [string tolower $Regular] } {
        # Register the font 'style'.
        set ::ms::data(fontchooser,style) $Regular

        # Update the 'FontChooser_Preview' font styles.
        font configure FontChooser_Preview  -slant roman \
                                           -weight normal;
    }

    # Correct the 'style' name case.
    .fontchooser.style.value set $::ms::data(fontchooser,style)

    return ""
}

## Update_Size_Preview
#
# Update the font size preview.
#
# Where:
#
# w      Should be the widget's real address involved.
#
# size   Should be the size provided by the user.
#
# It doesn't return anything.
proc ::ms::dialog::fontchooser::Update_Size_Preview { w size } {
    # Check the font 'size' provided.
    set index [lsearch -exact -nocase $::ms::data(fontchooser,sizes) $size]
    switch -- $index {
        -1  {
            # Reject the font 'size' provided, and put back the previous value.
            .fontchooser.size.value set $::ms::data(fontchooser,size)
        }
        default {
            # Update the font 'size' listbox.
            .fontchooser.size.list selection set $index

            # Register the font 'size'.
            set ::ms::data(fontchooser,size) $size

            # Update the 'FontChooser_Preview' font size.
            font configure FontChooser_Preview -size $::ms::data(fontchooser,size)
        }
    }

    return ""
}

## Update_Effects_Preview
#
# Update the font effects preview.
#
# It doesn't return anything.
proc ::ms::dialog::fontchooser::Update_Effects_Preview {} {
    # Update the 'FontChooser_Preview' font effects.
    font configure FontChooser_Preview -overstrike $::ms::data(fontchooser,overstrike) \
                                        -underline $::ms::data(fontchooser,underline);

    return ""
}

## Update_Entry
#
# Update the entry relative to the listbox address provided.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::dialog::fontchooser::Update_Entry { w } {
    # Check which listbox is involved.
    switch -- $w {
        .fontchooser.family.list {
            # Get the font 'family' index selected.
            set index [lindex $::ms::data($w,selected_indexes) 0]

            # Register the new font 'family' name.
            set ::ms::data(fontchooser,family) [lindex $::ms::data(fontchooser,families) $index]

            # Update the font 'family' entry.
            .fontchooser.family.value set $::ms::data(fontchooser,family)

            # Update the 'FontChooser_Preview' font family.
            font configure FontChooser_Preview -family $::ms::data(fontchooser,family)
        }
        .fontchooser.style.list  {
            # Get the translation of the styles available.
            set Bold       [lindex $::ms::data(fontchooser,styles) 0]
            set BoldItalic [lindex $::ms::data(fontchooser,styles) 1]
            set Italic     [lindex $::ms::data(fontchooser,styles) 2]
            set Regular    [lindex $::ms::data(fontchooser,styles) 3]

            # Get the font 'style' name selected.
            set index [lindex $::ms::data($w,selected_indexes) 0]
            set style [lindex $::ms::data(fontchooser,styles) $index]

            # Check the font 'style' selected.
            if { $style eq $Bold } {
                # Register the new font 'style' name.
                set ::ms::data(fontchooser,style) $Bold

                # Update the 'FontChooser_Preview' font styles.
                font configure FontChooser_Preview  -slant roman \
                                                   -weight bold;
            } elseif { $style eq $BoldItalic } {
                # Register the new font 'style' name.
                set ::ms::data(fontchooser,style) $BoldItalic

                # Update the 'FontChooser_Preview' font styles.
                font configure FontChooser_Preview  -slant italic \
                                                   -weight bold;
            } elseif { $style eq $Italic } {
                # Register the new font 'style' name.
                set ::ms::data(fontchooser,style) $Italic

                # Update the 'FontChooser_Preview' font styles.
                font configure FontChooser_Preview  -slant italic \
                                                   -weight normal;
            } elseif { $style eq $Regular } {
                # Register the new font 'style' name.
                set ::ms::data(fontchooser,style) $Regular

                # Update the 'FontChooser_Preview' font styles.
                font configure FontChooser_Preview  -slant roman \
                                                   -weight normal;
            }

            # Update the font 'style' entry.
            .fontchooser.style.value set $::ms::data(fontchooser,style)
        }
        .fontchooser.size.list {
            # Get the font 'size' index selected.
            set index [lindex $::ms::data($w,selected_indexes) 0]

            # Register the new font 'size' value.
            set ::ms::data(fontchooser,size) [lindex $::ms::data(fontchooser,sizes) $index]

            # Update the font 'size' entry.
            .fontchooser.size.value set $::ms::data(fontchooser,size)

            # Update the 'FontChooser_Preview' font size.
            font configure FontChooser_Preview -size $::ms::data(fontchooser,size)
        }
    }

    return ""
}

## Display_Values
#
# Display the font data.
#
# It doesn't return anything.
proc ::ms::dialog::fontchooser::Display_Values {} {
    # Select the font 'family' name.
    set index [lsearch -sorted -nocase $::ms::data(fontchooser,families) $::ms::data(fontchooser,family)]

    .fontchooser.family.value set $::ms::data(fontchooser,family)
    .fontchooser.family.list  selection clear 0 end
    .fontchooser.family.list  selection set $index
    .fontchooser.family.list  see $index

    # Select the font 'style' name.
    set index [lsearch -exact  -nocase $::ms::data(fontchooser,styles) $::ms::data(fontchooser,style)]

    .fontchooser.style.value set $::ms::data(fontchooser,style)
    .fontchooser.style.list  selection clear 0 end
    .fontchooser.style.list  selection set $index
    .fontchooser.style.list  see $index

    # Select the font 'size' name.
    set index [lsearch -sorted -integer $::ms::data(fontchooser,sizes) $::ms::data(fontchooser,size)]

    .fontchooser.size.value set $::ms::data(fontchooser,size)
    .fontchooser.size.list  selection clear 0 end
    .fontchooser.size.list  selection set $index
    .fontchooser.size.list  see $index

    return ""
}

#*EOF*