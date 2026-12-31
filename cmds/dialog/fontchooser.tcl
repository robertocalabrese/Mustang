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
namespace eval ::ms::dialog::fontchooser {}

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
            _wm resizable  .fontchooser 1 1
            _wm protocol   .fontchooser WM_DELETE_WINDOW [list set ::wait_for_the_user_choice "cancel"]
            _wm withdraw   .fontchooser

            #########################################
            ##                                     ##
            ##     ADD THE FONTCHOOSER WIDGETS     ##
            ##                                     ##
            #########################################

            label .fontchooser.family_label       -anchor w \
                                               -charwidth 0 \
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
                                                    -text [list "Family:"] \
                                            -textvariable {} \
                                               -underline -1 \
                                              -wraplength 0;

            entry .fontchooser.family_entry       -charwidth 30 \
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

            listbox .fontchooser.family_list     -activestyle underline \
                                                 -borderwidth 2 \
                                                       -class Listbox \
                                                       -cmenu {} \
                                                     -columns 30 \
                                             -exportselection 1 \
                                                        -font NormalFont \
                                                     -justify left \
                                                      -relief solid \
                                                        -rows 7 \
                                                   -scrollbar y \
                                                  -selectmode single \
                                                     -setgrid 0 \
                                                       -state normal \
                                                       -style Listbox \
                                                   -takefocus 1 \
                                                      -values $::ms::data(fontchooser,families);

            label .fontchooser.size_label       -anchor w \
                                             -charwidth 0 \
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

            entry .fontchooser.size_entry       -charwidth 3 \
                                                    -class TEntry \
                                                    -cmenu {} \
                                                 -datatype integer \
                                          -exportselection 1 \
                                                     -font NormalFont \
                                                     -from 6 \
                                                  -justify left \
                                                -maxlength enabled \
                                                  -padding [list 1p 3p 6p 3p] \
                                              -placeholder "" \
                                                     -show {} \
                                                    -state normal \
                                                    -style TEntry \
                                                       -to 72 \
                                                -takefocus 1;

            listbox .fontchooser.size_list     -activestyle underline \
                                               -borderwidth 2 \
                                                     -class Listbox \
                                                     -cmenu {} \
                                                   -columns 4 \
                                           -exportselection 1 \
                                                      -font NormalFont \
                                                   -justify left \
                                                    -relief solid \
                                                      -rows 7 \
                                                 -scrollbar y \
                                                -selectmode single \
                                                   -setgrid 0 \
                                                     -state normal \
                                                     -style Listbox \
                                                 -takefocus 1 \
                                                    -values $::ms::data(fontchooser,sizes);

            label .fontchooser.style_label       -anchor w \
                                              -charwidth 0 \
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

            entry .fontchooser.style_entry       -charwidth 15 \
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

            listbox .fontchooser.style_list     -activestyle underline \
                                                -borderwidth 2 \
                                                      -class Listbox \
                                                      -cmenu {} \
                                                    -columns 15 \
                                            -exportselection 1 \
                                                       -font NormalFont \
                                                    -justify left \
                                                     -relief solid \
                                                       -rows 7 \
                                                  -scrollbar none \
                                                 -selectmode single \
                                                    -setgrid 0 \
                                                      -state normal \
                                                      -style Listbox \
                                                  -takefocus 1 \
                                                     -values $::ms::data(fontchooser,styles);

            label .fontchooser.effect_label       -anchor w \
                                               -charwidth 0 \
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
                                                    -text "Effect:" \
                                            -textvariable {} \
                                               -underline -1 \
                                              -wraplength 0;

            combobox .fontchooser.effect_cb -charwidth $::ms::data(fontchooser,effects,maxlength) \
                                              -command "" \
                                             -datatype alpha \
                                              -justify left \
                                            -maxlength enabled \
                                                 -rows 4 \
                                                -state normal \
                                                -style TCombobox \
                                               -values $::ms::data(fontchooser,effects);

            label .fontchooser.sample_label       -anchor w \
                                               -charwidth 0 \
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
                                                    -text "Sample:" \
                                            -textvariable {} \
                                               -underline -1 \
                                              -wraplength 0;

            frame .fontchooser.display -borderwidth 2 \
                                             -class Frame \
                                             -cmenu {} \
                                            -height 300 \
                                           -padding [list 0] \
                                            -relief flat \
                                        -scrollable false \
                                         -takefocus 0 \
                                             -width 0;

            label .fontchooser.display.text       -anchor center \
                                               -charwidth 0 \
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
                                                    -text $::ms::data(fontchooser,preview_text) \
                                            -textvariable {} \
                                               -underline -1 \
                                              -wraplength 0;

            combobox .fontchooser.display.preview_cb -charwidth $::ms::data(fontchooser,previews,maxlength) \
                                                       -command "" \
                                                      -datatype alnum \
                                                       -justify left \
                                                     -maxlength enabled \
                                                          -rows 4 \
                                                         -state normal \
                                                         -style TCombobox \
                                                        -values $::ms::data(fontchooser,previews);

            frame .fontchooser.buttons      -class Frame \
                                            -cmenu {} \
                                           -height 0 \
                                          -padding [list 0] \
                                           -relief flat \
                                       -scrollable false \
                                        -takefocus 0 \
                                            -width 0;

            button .fontchooser.buttons.ok -charwidth 8 \
                                               -class TButton \
                                             -command [list set ::wait_for_the_user_choice "ok"] \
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

            button .fontchooser.buttons.cancel -charwidth 8 \
                                                   -class TButton \
                                                 -command [list set ::wait_for_the_user_choice "cancel"] \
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

            #######################################################
            ##                                                   ##
            ##     PACK/GRID THE FONT CHOOSER WINDOW WIDGETS     ##
            ##                                                   ##
            #######################################################

            # row 0
            grid .fontchooser.family_label    -row 0 \
                                           -column 0 \
                                             -padx [list 10p 15p] \
                                             -pady [list 10p 2p] \
                                           -sticky news;

            grid .fontchooser.family_entry    -row 0 \
                                           -column 1 \
                                             -padx [list 0   15p] \
                                             -pady [list 10p 2p] \
                                           -sticky we;

            grid .fontchooser.size_label    -row 0 \
                                         -column 2 \
                                           -padx [list 10p 15p] \
                                           -pady [list 10p 2p] \
                                         -sticky news;

            grid .fontchooser.size_entry    -row 0 \
                                         -column 3 \
                                           -padx [list 0   15p] \
                                           -pady [list 10p 2p] \
                                         -sticky we;

            grid .fontchooser.style_label    -row 0 \
                                          -column 4 \
                                            -padx [list 10p 15p] \
                                            -pady [list 10p 2p] \
                                          -sticky news;

            grid .fontchooser.style_entry    -row 0 \
                                          -column 5 \
                                            -padx [list 0   15p] \
                                            -pady [list 10p 2p] \
                                          -sticky we;

            grid .fontchooser.buttons    -row 0 \
                                      -column 6 \
                                        -padx [list 10p 15p] \
                                        -pady [list 10p 10p] \
                                     -rowspan 6 \
                                      -sticky news;

            # row 1
            grid .fontchooser.family_list     -row 1 \
                                           -column 1 \
                                             -padx [list 0  15p] \
                                             -pady [list 2p 10p] \
                                          -rowspan 6 \
                                           -sticky news;

            grid .fontchooser.size_list     -row 1 \
                                         -column 3 \
                                           -padx [list 0  15p] \
                                           -pady [list 2p 10p] \
                                        -rowspan 6 \
                                         -sticky news;

            grid .fontchooser.style_list     -row 1 \
                                          -column 5 \
                                            -padx [list 0  15p] \
                                            -pady [list 2p 10p] \
                                         -rowspan 6 \
                                          -sticky news;

            # row 7
            grid .fontchooser.effect_label    -row 7 \
                                           -column 0 \
                                             -padx [list 10p 15p] \
                                             -pady [list 0   10p] \
                                           -sticky we;

            grid .fontchooser.effect_cb    -row 7 \
                                        -column 1 \
                                          -padx [list 0  15p] \
                                          -pady [list 2p 10p] \
                                        -sticky w;

            # row 8
            grid .fontchooser.sample_label    -row 8 \
                                           -column 0 \
                                             -padx [list 10p 15p] \
                                             -pady [list 10p 2p] \
                                           -sticky news;

            grid .fontchooser.display        -row 8 \
                                          -column 1 \
                                      -columnspan 5 \
                                            -padx [list 0  15p] \
                                            -pady [list 2p 10p] \
                                         -rowspan 5 \
                                          -sticky news;

            grid rowconfigure    .fontchooser [list 9] -weight 1
            grid columnconfigure .fontchooser [list 1] -weight 1

            # Place
            place .fontchooser.display.text     -anchor center \
                                            -bordermode outside \
                                             -relheight 0.98 \
                                              -relwidth 0.98 \
                                                  -relx 0.5 \
                                                  -rely 0.5;

            place .fontchooser.display.preview_cb     -anchor ne \
                                                  -bordermode outside \
                                                      -height "" \
                                                       -width "" \
                                                        -relx 1.0 \
                                                        -rely 0 \
                                                           -x -10p \
                                                           -y 10p;

            # Pack
            pack .fontchooser.buttons.ok     -side top -padx [list 10p 0] -pady [list 0   0] -anchor ne
            pack .fontchooser.buttons.cancel -side top -padx [list 10p 0] -pady [list 10p 0] -anchor ne

            ######################
            ##                  ##
            ##     BINDINGS     ##
            ##                  ##
            ######################

            _bind .fontchooser.family_list.listbox  <<ListboxSelect>> [list ::ms::dialog::fontchooser::New_Family_Selected]
            _bind .fontchooser.size_list.listbox    <<ListboxSelect>> [list ::ms::dialog::fontchooser::New_Size_Selected]
            _bind .fontchooser.style_list           <<ListboxSelect>> [list ::ms::dialog::fontchooser::New_Style_Selected]
        }
    }

    # Display the values.
    ::ms::dialog::fontchooser::Display_Values

    # Add the entries commands.
    .fontchooser.family_entry       configure -command [list ::ms::dialog::fontchooser::New_Family_Inserted]
    .fontchooser.size_entry         configure -command [list ::ms::dialog::fontchooser::New_Size_Inserted]
    .fontchooser.style_entry        configure -command [list ::ms::dialog::fontchooser::New_Style_Inserted]
    .fontchooser.effect_cb          configure -command [list ::ms::dialog::fontchooser::New_Effect_Inserted]
    .fontchooser.display.preview_cb configure -command [list ::ms::dialog::fontchooser::New_Preview_Inserted]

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
    _focus -force .fontchooser.buttons.ok

    puts "[_winfo width .fontchooser] x [_winfo height .fontchooser]"

    return ""
}

#################################
##                             ##
##     INTERNAL PROCEDURES     ##
##                             ##
#################################

## New_Family_Inserted
#
# A new family was provided in the relative entry widget.
# Update the family listbox selection and the preview text.
#
# Where:
#
# w        Should be the widget's real address involved.
#
# family   Should be the family name provided by the user.
#
# It doesn't return anything.
proc ::ms::dialog::fontchooser::New_Family_Inserted { w family } {
    # Check the font 'family' provided.
    set index [lsearch -exact -nocase $::ms::data(fontchooser,families) $family]
    switch -- $index {
        -1      {}
        default {
            # Register the font 'family'.
            set ::ms::data(fontchooser,family) [lindex $::ms::data(fontchooser,families) $index]



            # Update the font 'family' listbox.
            .fontchooser.family_list selection set $index

            # Update the 'FontChooser_Preview' font family.
            font configure FontChooser_Preview -family $::ms::data(fontchooser,family)
        }
    }

    # Correct the 'family' name.
    .fontchooser.family_entry set $::ms::data(fontchooser,family)

    return ""
}

## New_Size_Inserted
#
# A new size was provided in the relative entry widget.
# Update the size listbox selection and the preview text.
#
# Where:
#
# w      Should be the widget's real address involved.
#
# size   Should be the size provided by the user.
#
# It doesn't return anything.
proc ::ms::dialog::fontchooser::New_Size_Inserted { w size } {
    # Check the font 'size' provided.
    set index [lsearch -exact -nocase $::ms::data(fontchooser,sizes) $size]
    switch -- $index {
        -1  {
            # Reject the font 'size' provided, and put back the previous value.
            .fontchooser.size_entry set $::ms::data(fontchooser,size)
        }
        default {
            # Register the font 'size'.
            set ::ms::data(fontchooser,size) $size

            # Update the font 'size' listbox.
            .fontchooser.size_list selection set $index

            # Update the 'FontChooser_Preview' font size.
            font configure FontChooser_Preview -size $::ms::data(fontchooser,size)
        }
    }

    return ""
}

## New_Style_Inserted
#
# A new style was provided in the relative entry widget.
# Update the style listbox selection and the preview text.
#
# Where:
#
# w       Should be the widget's real address involved.
#
# style   Should be the style provided by the user.
#
# It doesn't return anything.
proc ::ms::dialog::fontchooser::New_Style_Inserted { w style } {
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

        # Update the font 'style' listbox.
        .fontchooser.style_list selection set 0

        # Update the 'FontChooser_Preview' font styles.
        font configure FontChooser_Preview  -slant roman \
                                           -weight bold;
    } elseif { $style eq [string tolower $BoldItalic] } {
        # Register the font 'style'.
        set ::ms::data(fontchooser,style) $BoldItalic

        # Update the font 'style' listbox.
        .fontchooser.style_list selection set 1

        # Update the 'FontChooser_Preview' font styles.
        font configure FontChooser_Preview  -slant italic \
                                           -weight bold;
    } elseif { $style eq [string tolower $Italic] } {
        # Register the font 'style'.
        set ::ms::data(fontchooser,style) $Italic

        # Update the font 'style' listbox.
        .fontchooser.style_list selection set 2

        # Update the 'FontChooser_Preview' font styles.
        font configure FontChooser_Preview  -slant italic \
                                           -weight normal;
    } elseif { $style eq [string tolower $Regular] } {
        # Register the font 'style'.
        set ::ms::data(fontchooser,style) $Regular

        # Update the font 'style' listbox.
        .fontchooser.style_list selection set 3

        # Update the 'FontChooser_Preview' font styles.
        font configure FontChooser_Preview  -slant roman \
                                           -weight normal;
    }

    # Correct the 'style' name.
    .fontchooser.style_entry set $::ms::data(fontchooser,style)

    return ""
}

## New_Effect_Inserted
#
# A new effect was provided in the relative entry widget.
# Update the effect listbox selection and the preview text.
#
# Where:
#
# w      Should be the widget's real address involved.
#
# effect   Should be the effect provided by the user.
#
# It doesn't return anything.
proc ::ms::dialog::fontchooser::New_Effect_Inserted { w effect } {
    # Check the font 'effect' provided.
    if { $effect eq [lindex $::ms::data(fontchooser,effects) 0] } {
        # Update the 'FontChooser_Preview' font effects.
        font configure FontChooser_Preview -overstrike 1 \
                                            -underline 1;
    } elseif { $effect eq [lindex $::ms::data(fontchooser,effects) 1] } {
        # Update the 'FontChooser_Preview' font effects.
        font configure FontChooser_Preview -overstrike 0 \
                                            -underline 0;
    } elseif { $effect eq [lindex $::ms::data(fontchooser,effects) 2] } {
        # Update the 'FontChooser_Preview' font effects.
        font configure FontChooser_Preview -overstrike 1 \
                                            -underline 0;
    } else {
        # Update the 'FontChooser_Preview' font effects.
        font configure FontChooser_Preview -overstrike 0 \
                                            -underline 1;
    }

    return ""
}

## New_Preview_Inserted
#
# A new preview was provided in the relative entry widget.
# Update the preview listbox selection and the preview text.
#
# Where:
#
# w         Should be the widget's real address involved.
#
# preview   Should be the preview text provided by the user.
#
# It doesn't return anything.
proc ::ms::dialog::fontchooser::New_Preview_Inserted { w preview } {
     # Register the font preview sample text.
    if { $preview eq [lindex $::ms::data(fontchooser,previews) 0] } {
        set ::ms::data(fontchooser,preview_text) "abcdefghijklmnopqrstuvwxyz"
    } elseif { $preview eq [lindex $::ms::data(fontchooser,previews) 1] } {
        set ::ms::data(fontchooser,preview_text) "0123456789"
    } elseif { $preview eq [lindex $::ms::data(fontchooser,previews) 2] } {
        set ::ms::data(fontchooser,preview_text) "!?@#$%&<>^_-+*:;,.="
    } else {
        set ::ms::data(fontchooser,preview_text) "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    }

    # Update the displayed sample text.
    .fontchooser.display.text configure -text $::ms::data(fontchooser,preview_text)

    return ""
}

## New_Family_Selected
#
# A new family was selected in the relative listbox widget.
# Update the family entry and the preview text.
#
# It doesn't return anything.
proc ::ms::dialog::fontchooser::New_Family_Selected {} {
    # Get the font 'family' index selected.
    set index [lindex $::ms::data(.fontchooser.family_list,selected_indexes) 0]

    # Register the new font 'family' name.
    set ::ms::data(fontchooser,family) [lindex $::ms::data(fontchooser,families) $index]

    # Update the font 'family' entry.
    .fontchooser.family_entry set $::ms::data(fontchooser,family)

    # Update the 'FontChooser_Preview' font family.
    font configure FontChooser_Preview -family $::ms::data(fontchooser,family)

    return ""
}

## New_Size_Selected
#
# A new size was selected in the relative listbox widget.
# Update the size entry and the preview text.
#
# It doesn't return anything.
proc ::ms::dialog::fontchooser::New_Size_Selected {} {
    # Get the font 'size' index selected.
    set index [lindex $::ms::data(.fontchooser.size_list,selected_indexes) 0]

    # Register the new font 'size' value.
    set ::ms::data(fontchooser,size) [lindex $::ms::data(fontchooser,sizes) $index]

    # Update the font 'size' entry.
    .fontchooser.size_entry set $::ms::data(fontchooser,size)

    # Update the 'FontChooser_Preview' font size.
    font configure FontChooser_Preview -size $::ms::data(fontchooser,size)

    return ""
}

## New_Style_Selected
#
# A new style was selected in the relative listbox widget.
# Update the style entry and the preview text.
#
# It doesn't return anything.
proc ::ms::dialog::fontchooser::New_Style_Selected {} {
    # Get the translation of the styles available.
    set Bold       [lindex $::ms::data(fontchooser,styles) 0]
    set BoldItalic [lindex $::ms::data(fontchooser,styles) 1]
    set Italic     [lindex $::ms::data(fontchooser,styles) 2]
    set Regular    [lindex $::ms::data(fontchooser,styles) 3]

    # Get the font 'style' name selected.
    set index [lindex $::ms::data(.fontchooser.style_list,selected_indexes) 0]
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
    .fontchooser.style_entry set $::ms::data(fontchooser,style)

    return ""
}

## Display_Values
#
# Display the font data.
#
# It doesn't return anything.
proc ::ms::dialog::fontchooser::Display_Values {} {
    # Select the font 'family' name.
    set index [lsearch -exact -nocase $::ms::data(fontchooser,families) $::ms::data(fontchooser,family)]

    .fontchooser.family_entry set $::ms::data(fontchooser,family)
    .fontchooser.family_list  selection clear 0 end
    .fontchooser.family_list  selection set $index
    .fontchooser.family_list  see $index

    # Select the font 'size' value.
    set index [lsearch -exact -integer $::ms::data(fontchooser,sizes) $::ms::data(fontchooser,size)]

    .fontchooser.size_entry set $::ms::data(fontchooser,size)
    .fontchooser.size_list  selection clear 0 end
    .fontchooser.size_list  selection set $index
    .fontchooser.size_list  see $index

    puts "size: $::ms::data(fontchooser,size)"

    # Select the font 'style' name.
    set index [lsearch -exact -nocase $::ms::data(fontchooser,styles) $::ms::data(fontchooser,style)]

    .fontchooser.style_entry set $::ms::data(fontchooser,style)
    .fontchooser.style_list  selection clear 0 end
    .fontchooser.style_list  selection set $index
    .fontchooser.style_list  see $index

    # Select the font 'effect' name.
    .fontchooser.effect_cb set $::ms::data(fontchooser,effect)

    # Select the font 'preview' name.
    .fontchooser.display.preview_cb set $::ms::data(fontchooser,preview_name)

    return ""
}

#*EOF*