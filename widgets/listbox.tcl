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

# Symbols meanings that may be used by the widget's synopsis:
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

# Symbols meanings that may be used by the widget's infos:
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

## listbox
#
#### DESCRIPTION:
#
# The listbox command creates a new window (given by the *window* argument) and makes it into a listbox widget.
# A listbox is a widget that displays a list of strings, one per line.
# One or more elements may be selected as described below.
# When first created a listbox may or may not have elements, depending if **-values** has been provided or not.
# If **-values** has been provided, the first element of **-values** will be automatically selected.
# If a listbox is exporting its selection (see **-exportselection** option), then it will observe the standard
# **X11** protocols for handling the selection.
# Listbox selections are available as type **STRING**; the value of the selection will be the text of the selected
# elements, with newlines separating the elements.
# At any time the listbox will always have at least one index selected (unless the listbox has no values).
#
# This is a complete rewrite of the Tk listbox widget, it doesn't act like it (see the **BINDING** section).
#
# Note 1: At the time this command is invoked, there must not exist a window with the same pathname,
#         but the pathname's parents must exists.
#         *Window* may be provided either as a short or as a real address, the address returned will be:
#            - A short address, if the *window* provided as input is a short address.
#            - A real address, if the *window* provided as input is a real address.
#
# Note 2: Depending on the **-scrollable** option value, two kinds of listbox structures are possible.
#         The mustang simple listbox (**-scrollable** false) is a single listbox widget.
#         The mustang scrollable listbox (**-scrollable** true) is a megawidget composed by an hull object
#         (the megawidget container), a listbox object, two scrollbar objects (displayed only when needed) and
#         two fake scrollbar objects (displayed only when needed).
#
# Additional options, described below, may be specified on the command line to configure aspects of the listbox.
#
#### SYNOPSIS:
#
#   **listbox**  *window* ?*option value*? ... ?*option value*?
#
#### WIDGET OPTIONS:
#
# Note: Every option listed here can be:
#          - Retrieved with the **configure** or **cget** command with no exceptions.
#          - Changed with the **configure** command, unless stated otherwise.
#
# **-activestyle**            It's a string that specifies the style in which to draw the active element.
#                             Allowed values:
#                                **dotbox**    --> Show a focus ring around the active element.
#                                **none**      --> No special indication.
#                                **underline** --> Underline the active element.
#
#                             The active element represent the cursor current location.
#                             The active style will be visible only upon selected items, otherwise the cursor location
#                             will be represented by the preselection color.
#                             See the **BINDING** section to know more about preselected items.
#
#                             If not provided, defaults to **underline**.
#
# **-background**             It's a list that specifies the color to use as background.
#                             See the **COLOR OPTION** section to know how this list should be composed.
#
#                             Note: This is a styleable option.
#
#                                   If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                            Only the developer can.
#
#                                   If it's not provided --> The widget will follow the **-background** specified in its style.
#                                                            If there isn't one, the **-background** of the **Listbox** style
#                                                            will be used instead.
#                                                            The **-background** will not abide by its mapping values, if any.
#                                                            It is not supposed to change when the widget's dynamyc state changes.
#
#                             See also **-shellbackground** and **-foreground**.
#
# **-bordercolor**            It's a list that specifies the color to use as bordercolor.
#                             See the **COLOR OPTION** section to know how this list should be composed.
#
#                             Note: It's only meaningful for widgets with a **solid** relief.
#
#                             Note: It's only meaningful for themes that use the 'clam' engine (like the 'Halo' theme).
#
#                             Note: This is a styleable option.
#
#                                   If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                            Only the developer can.
#
#                                   If it's not provided --> The widget will follow the **-bordercolor** specified in its style.
#                                                            If there isn't one, the **-bordercolor** of the **Listbox** style
#                                                            will be used instead.
#                                                            The **-bordercolor** will always abide by its mapping values, if any.
#                                                            Styles, mappings and states events are allowed to change its value.
#
#                             See also **-borderwidth** and **-relief**.
#
# **-borderwidth**            Specifies the width of the three-dimensional border to draw around the outside of the widget,
#                             if such a border is being drawn.
#                             The **-relief** option typically determines this.
#
#                             The value may also be used when drawing three-dimensional effects in the widget's interior.
#                             The value may have any of the forms acceptable to [Tk_GetPixels](https://www.tcl-lang.org/man/tcl9.0/TkLib/GetPixels.html)
#                             (pixels, points, inches, millimeters or centimeters).
#
#                             Note: **0** is not accepted as a valid value, listboxes will always be bordered.
#
#                             Note: This is a styleable option.
#
#                                   If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                            Only the developer can.
#
#                                   If it's not provided --> The widget will follow the **-borderwidth** specified in its style.
#                                                            If there isn't one, the **-borderwidth** of the **Listbox** style
#                                                            will be used instead.
#                                                            The **-borderwidth** will not abide by its mapping values, if any.
#                                                            It is not supposed to change when the widget's dynamyc state changes.
#
#                             See also **-bordercolor** and **-relief**.
#
# **-class**                  Specifies a class for the widget.
#                             It is mainly used to make bindings for widgets that have the same class.
#
#                             Note: This option may only be provided while creating the widget.
#                                   Attempts to change this value after the widget is created by using the **configure**
#                                   command, will be ignored by mustang.
#
#                             If not provided, defaults to **Listbox**.
#
# **-columns**                Specifies the desired columns for the window in units of characters in the font given by the
#                             **-font** option.
#                             If the font does not have a uniform width then the width of the character **0** is used in
#                             translating from character units to screen units.
#                             If zero or less, then the desired height for the window is made just large enough to hold all
#                             the elements in the listbox.
#
#                             See also **-rows**.
#
# **-cursor**                 Specifies the mouse cursor to be used inside the widget.
#                             If an empty string is specified, it indicates that the widget should defer to it's parent for
#                             cursor specification.
#
#                             See the [cursors](/wiki/cursors/index.md) wiki page to know which cursors are allowed.
#
#                             Note: If the widget's physical state is disabled, the cursor shape upon the listbox will always
#                                   be the 'arrow'.
#
#                             Note: This is a styleable option.
#
#                                   If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                            Only the developer can.
#
#                                   If it's not provided --> The widget will follow the **-cursor** specified in its style.
#                                                            If there isn't one, the **-cursor** of the **Listbox** style
#                                                            will be used instead.
#                                                            The **-cursor** will not abide by its mapping values, if any.
#                                                            It is not supposed to change when the widget's dynamyc state changes.
#
# **-exportselection**        Specifies whether or not a selection in the widget should also be the X selection.
#                             The value may have any of the forms accepted by [Tcl_GetBoolean](https://www.tcl-lang.org/man/tcl9.0/TclLib/GetInt.html),
#                             such as **true**, **false**, **0**, **1**, **yes**, or **no**.
#                             If the selection is exported, then selecting in the widget deselects the current X selection,
#                             selecting outside the widget deselects any widget's selection, and the widget will respond to
#                             selection retrieval requests when it has a selection.
#
#                             If not provided, defaults to **0**.
#
# **-font**                   Specifies the font to use for the elements displayed by the widget.
#                             The widget will accept as fontname any font created with the **font** command, including any Tk
#                             defaults fonts, the new mustang fonts (**BiggestFont**, **BiggerFont**, **NormalFont**, **SmallerFont**,
#                             **SmallestFont** and **MonospaceFont**) or fonts defined by the developer itself.
#
#                             Note: This is a styleable option.
#
#                                   If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                            Only the developer can.
#
#                                   If it's not provided --> The widget will follow the **-font** specified in its style.
#                                                            If there isn't one, the **-font** of the **Listbox** style
#                                                            will be used instead.
#                                                            The **-font** will not abide by its mapping values, if any.
#                                                            It is not supposed to change when the widget's dynamyc state changes.
#
#                             See also **-foreground**.
#
# **-foreground**             It's a list that specifies the color to use as foreground.
#                             See the **COLOR OPTION** section to know how this list should be composed.
#
#                             Note: This is a styleable option.
#
#                                   If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                            Only the developer can.
#
#                                   If it's not provided --> The widget will follow the **-foreground** specified in its style.
#                                                            If there isn't one, the **-foreground** of the **Listbox** style
#                                                            will be used instead.
#                                                            The **-foreground** will not abide by its mapping values, if any.
#                                                            It is not supposed to change when the widget's dynamyc state changes.
#
#                             See also **-background** and **-font**.
#
# **-preselectbackground**    It's a list that specifies the color to use as preselected background.
#                             See the **COLOR OPTION** section to know how this list should be composed.
#
#                             Note: This is a styleable option.
#
#                                   If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                            Only the developer can.
#
#                                   If it's not provided --> The widget will follow the **-preselectbackground** specified in its style.
#                                                            If there isn't one, the **-preselectbackground** of the **Listbox** style
#                                                            will be used instead.
#                                                            The **-preselectbackground** will not abide by its mapping values, if any.
#                                                            It is not supposed to change when the widget's dynamyc state changes.
#
#                             See also **-selectbackground**.
#
# **-preselectforeground**    It's a list that specifies the color to use as preselected foreground.
#                             See the **COLOR OPTION** section to know how this list should be composed.
#
#                             Note: This is a styleable option.
#
#                                   If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                            Only the developer can.
#
#                                   If it's not provided --> The widget will follow the **-preselectforeground** specified in its style.
#                                                            If there isn't one, the **-preselectforeground** of the **Listbox** style
#                                                            will be used instead.
#                                                            The **-preselectforeground** will not abide by its mapping values, if any.
#                                                            It is not supposed to change when the widget's dynamyc state changes.
#
#                             See also **-selectforeground**.
#
# **-relief**                 Specifies the three-dimensional effect desired for the widget.
#                             The value indicates how the widget's interior should appear relative to its exterior.
#                             For example, *raised* means the widget's interior should appear to protrude from the screen,
#                             relative to the exterior of the widget.
#
#                             The widget will accept as relief any of the following values:
#                                **flat**,
#                                **groove**,
#                                **raised**,
#                                **ridge**,
#                                **solid**,
#                                **sunken**.
#
#                             Note: This is a styleable option.
#
#                                   If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                            Only the developer can.
#
#                                   If it's not provided --> The widget will follow the **-relief** specified in its style.
#                                                            If there isn't one, the **-relief** of the **Listbox** style
#                                                            will be used instead.
#                                                            The **-relief** will not abide by its mapping values, if any.
#                                                            It is not supposed to change when the widget's dynamyc state changes.
#
#                             See also **-bordercolor** and **-borderwidth**.
#
# **-rows**                   Specifies the desired rows for the window, in units of characters in the font given by the
#                             **-font** option.
#                             If the font does not have a uniform height then the height of the character **0** is used in
#                             translating from character units to screen units.
#                             If zero or less, then the desired width for the window is made just large enough to hold all
#                             the elements in the listbox.
#
#                             See also **-columns**.
#
# **-scrollable**             Specifies a boolean value indicating wheter or not the widget should be scrollable.
#                             If **true**, a megawidget structure (with two scrollbars) will be constructed instead of a
#                             single listbox widget.
#
#                             The scrollbars will be automatically managed by Tk with the following rules:
#                                The horizontal scrollbar is defined to be *needed* each time the widget's *content* width is
#                                bigger than the widget's *viewport* width and *not needed* when it's not.
#
#                                The vertical scrollbar is defined to be *needed* each time the widget's *content* height is
#                                bigger than the widget's *viewport* height and *not needed* when it's not.
#
#                                If a scrollbar is currently needed, then it will be displayed (if it's not already displayed)
#                                and it's related fake scrollbar will be removed.
#                                If a scrollbar is not currently needed, then it will not be displayed (or removed if it was
#                                already displayed) and it's related fake scrollbar will be displayed.
#
#                             Note: This option may be provided while creating the widget.
#                                   Attempts to change this value after the widget was created by using the **configure** command,
#                                   will be ignored by mustang.
#
#                             If not provided, defaults to **false** (meaning no scrollbar).
#
# **-selectbackground**       It's a list that specifies the background color to use when displaying selected items.
#                             See the **COLOR OPTION** section to know how this list should be composed.
#
#                             Note: This is a styleable option.
#
#                                   If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                            Only the developer can.
#
#                                   If it's not provided --> The widget will follow the **-selectbackground** specified in its style.
#                                                            If there isn't one, the **-selectbackground** of the **Listbox** style
#                                                            will be used instead.
#                                                            The **-selectbackground** will not abide by its mapping values, if any.
#                                                            It is not supposed to change when the widget's dynamyc state changes.
#
#                             See also **-selectforeground** and **-insertborderwidth**.
#
# **-selectborderwidth**      Specifies a non-negative value indicating the width of the 3-D border to draw around selected items.
#                             The value may have any of the forms acceptable to [Tk_GetPixels](https://www.tcl-lang.org/man/tcl9.0/TkLib/GetPixels.html).
#
#                             Note: A value of **0** means no border.
#
#                             Note: This is a styleable option.
#
#                                   If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                            Only the developer can.
#
#                                   If it's not provided --> The widget will follow the **-selectborderwidth** specified in its style.
#                                                            If there isn't one, the **-selectborderwidth** of the **Listbox** style
#                                                            will be used instead.
#                                                            The **-selectborderwidth** will not abide by its mapping values, if any.
#                                                            It is not supposed to change when the widget's dynamyc state changes.
#
#                             See also **-selectbackground** and **-selectforeground**.
#
# **-selectforeground**       It's a list that specifies the foreground color to use when displaying selected items.
#                             See the **COLOR OPTION** section to know how this list should be composed.
#
#                             Note: This is a styleable option.
#
#                                   If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                            Only the developer can.
#
#                                   If it's not provided --> The widget will follow the **-selectforeground** specified in its style.
#                                                            If there isn't one, the **-selectforeground** of the **Listbox** style
#                                                            will be used instead.
#                                                            The **-selectforeground** will not abide by its mapping values, if any.
#                                                            It is not supposed to change when the widget's dynamyc state changes.
#
#                             See also **-selectbackground** and **-selectborderwidth**.
#
# **-selectmode**             Specifies one of several styles for manipulating the selection.
#                             Allowed values are **single** and **multiple**.
#                             See the **BINDING** section to know more about the selectmode option.
#
#                             If not provided, defaults to **single**.
#
# **-shellbackground**        It's a list that specifies the color to use as background structure.
#                             This color will be used in the interspaces between the mustang objects that compose the listbox and
#                             should reflects the widget's parent background.
#                             See the **COLOR OPTION** section to know how this list should be composed.
#
#                             Note: It's only meaningful for scrollable listbox.
#
#                             Note: This is a styleable option.
#
#                                   If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                            Only the developer can.
#
#                                   If it's not provided --> The widget will follow the **-shellbackground** specified in its style.
#                                                            If there isn't one, the **-shellbackground** of the **Listbox** style
#                                                            will be used instead.
#                                                            The **-shellbackground** will always abide by its mapping values, if any.
#                                                            Styles, mappings and states events are allowed to change its value.
#
#                                                            Note: The **-shellbackground** should change rarely, for example upon
#                                                                  an **Activate**/**Deactivate** event.
#
#                             See also **-background** and **-foreground**.
#
# **-state**                  Specifies the state for the widget.
#                             Setting it changes the widget's **physical** state and the widget's *look* (because it's a classic
#                             widget and do not support natively any dynamic states).
#
#                             Allowed states values are **normal** or **disabled**.
#
#                             Note that if the listbox is disabled then items may not be inserted or deleted, and selection cannot
#                             be modified.
#
#                             If not provided, defaults to **normal**.
#
# **-style**                  Specifies a custom widget's style.
#                             Style should be already exists at the time the widget is created.
#
#                             See the [style](/wiki/commands/style.md) wiki page to know more about styles.
#
#                             If not provided, defaults to **Listbox**.
#
# **-takefocus**              Determines whether or not the widget will accept the focus during keyboard traversal (e.g., **Tab**
#                             and **Shift-Tab**).
#
#                             Before setting the focus to a widget, the traversal scripts consult the value of the
#                             *-takefocus* option.
#                                **0** --> It means that the widget should be skipped entirely during keyboard traversal.
#                                **1** --> It means that the widget should receive the input focus as long as it is viewable
#                                          and all of its ancestors are mapped.
#
#                             Differently than Tk, mustang does not allow the empty string as a valid value.
#
#                             Note: Widgets will ignore any takefocus values while in the **disabled** state.
#                                   The moment the widget becomes **normal** the takefocus specified will be taken into consideration.
#
#                             If not provided, defaults to **0**.
#
# **-values**                 It's a list that specifies the items to display inside the widget.
#                             If *values* changes, the widget will automatically update itself to reflect the new data.
#
#                             If not provided, defaults to the empty string (meaning no items will be displayed inside the widget).
#
# **-xscrollcommand**         Specifies the prefix for a command used to communicate with horizontal scrollbars.
#                             When the view in the widget's window changes (or whenever anything else occurs that could change
#                             the display in a scrollbar, such as a change in the total size of the widget's contents), the widget
#                             will generate a Tcl command by concatenating the scroll command and two numbers.
#                             Each of the numbers is a fraction between **0** and **1.0**, which indicates a position in the document.
#                             **0** indicates the beginning of the document, **1.0** indicates the end, **0.333** indicates a position
#                             one third the way through the document, and so on.
#                             The first fraction indicates the first information in the document that is visible in the window, and the
#                             second fraction indicates the information just after the last portion that is visible.
#                             The command is then passed to the Tcl interpreter for execution.
#                             Typically the **-xscrollcommand** option consists of the path name of a scrollbar widget followed by
#                             **set**, e.g. **.x_scrollbar set**: this will cause the scrollbar to be updated whenever the view in the
#                             window changes.
#                             If this option is not specified, then no command will be executed.
#
#                             Note: This option is ignored for scrollable listbox (**-scrollable true**) where its value is set to the
#                                   empty string.
#
#                             If not specified defaults to the empty string.
#
#                             See also **-yscrollcommand** and **-scrollable**.
#
# **-yscrollcommand**         Specifies the prefix for a command used to communicate with vertical scrollbars.
#                             When the view in the widget's window changes (or whenever anything else occurs that could change
#                             the display in a scrollbar, such as a change in the total size of the widget's contents), the widget
#                             will generate a Tcl command by concatenating the scroll command and two numbers.
#                             Each of the numbers is a fraction between **0** and **1.0**, which indicates a position in the document.
#                             **0** indicates the beginning of the document, **1.0** indicates the end, **0.333** indicates a position
#                             one third the way through the document, and so on.
#                             The first fraction indicates the first information in the document that is visible in the window, and the
#                             second fraction indicates the information just after the last portion that is visible.
#                             The command is then passed to the Tcl interpreter for execution.
#                             Typically the **-yscrollcommand** option consists of the path name of a scrollbar widget followed by
#                             **set**, e.g. **.y_scrollbar set**: this will cause the scrollbar to be updated whenever the view in the
#                             window changes.
#                             If this option is not specified, then no command will be executed.
#
#                             Note: This option is ignored for scrollable listbox (**-scrollable true**) where its value is set to the
#                                   empty string.
#
#                             If not specified defaults to the empty string.
#
#                             See also **-xscrollcommand** and **-scrollable**.
#
#### WIDGET COMMAND:
#
# The listbox command creates a new command whose name is the same as the pathname of the listbox's window.
# This command may be used to invoke various operations on the widget.
# It has the following general form:
#
#   *window* *action* ?*arg* *arg* ... *arg*?
#
# *Window* is the name of the command, which is the same as the listbox widget's pathname.
# *Actions* and the *arg*s determine the exact behavior of the *window* command.
#
# The following commands are possible for listbox widgets:
#
#   *window* **bbox** *index*
#     Returns a list of four numbers describing the bounding box of the text in the element given by *index*.
#
#     The first two elements of the list give the x and y coordinates of the upper-left corner of the screen area
#     covered by the text (specified in pixels relative to the widget) and the last two elements give the width and height
#     of the area, in pixels.
#
#     If no part of the element given by *index* is visible on the screen, or if *index* refers to a non-existent element,
#     then the result is an empty string; if the element is partially visible, the result gives the full area of the element,
#     including any parts that are not visible.
#
#   *window* **cget** *option*
#     Returns the current value of the option given by *option*.
#     *Option* may be one of the widget's options accepted by the listbox command (See **WIDGET OPTIONS**).
#
#   *window* **configure** ?*option*? ?*value*? ?*option* *value*? ... ?*option* *value*?
#     Query or modify the configuration options of the widget.
#
#     If no 'option' is specified, returns a list describing all of the available options with their current theme values
#     and current values.
#
#     If an 'option' is specified with no value, then the command returns a list describing the one named option.
#     This list will be identical to the corresponding sublist of the value returned if no option is specified.
#
#     If one or more 'option value' pairs are specified, then the command modifies the given widget's option(s)
#     to have the given value(s) and the command returns an empty string.
#
#     Some options are not configurable, some can only be setted at creation time.
#     See 'WIDGET OPTIONS' to know which one is configurable and which one is not.
#
#   *window* **curselection**
#     Returns a list containing the numerical indices of all of the elements in the listbox that are currently selected.
#     If there are no elements selected in the listbox then an empty string is returned.
#
#   *window* **delete** *first* ?*last*?
#     Deletes one or more elements of the listbox. *First* and *last* are indices specifying the first and last
#     elements in the range to delete.
#     If *last* is not specified only the element at *first* will be deleted.
#     If the only selected element is deleted, the first element will be selected because one element must always be selected.
#     Returns an empty string.
#
#   *window* **get** *first* ?*last*?
#     If *last* is omitted, returns the contents of the listbox element indicated by *first*, or an empty string
#     if first refers to a non-existent element.
#     If *last* is specified, the command returns a list whose elements are all of the listbox elements between
#     *first* and *last*, inclusive.
#     Both *first* and *last* may have any of the standard forms for indices.
#
#   *window* **identify** **element** *x* *y*
#     Returns the name of the element under the point given by *x* and *y*, or an empty string if the mouse pointer
#     does not lie within any element. *X* and *y* are pixel coordinates relative to the widget.
#
#   *window* **index** *index*
#     Returns the integer index value that corresponds to *index*.
#     Integer indexes lesser than **0** or bigger than the last available index will be truncated.
#
#   *window* **insert** *index* *element* ?*element*? ... ?*element*?
#     Inserts one or more new elements in the list just before the element given by *index*.
#     If *index* is specified as **end** then the new elements are added to the end of the list.
#     Returns an empty string.
#
#   *window* **instate** *statespec* ?*script*?
#     Test the widget's dynamic state.
#     If *script* is not specified, returns **1** if the widget's dynamic state matches *statespec* and **0** otherwise.
#     If *script* is specified it's equivalent to:
#
#        if { [*window* **instate** *stateSpec*] } *script*
#
#     See the [mustang intro](/wiki/commands/intro.md) wiki page to know the names of the allowed dynamic states.
#
#   *window* **see** *index*
#     Adjust the view in the listbox so that the element given by index is visible.
#     If the element is already visible then the command has no effect; if the element is near one edge of the
#     window then the listbox scrolls to bring the element into view at the edge; otherwise the listbox scrolls
#     to center the element.
#
#     Returns an empty string.
#
#   *window* **nearest** *y*
#     Given a y-coordinate within the listbox window, this command returns the index of the (visible) listbox element
#     nearest to that y-coordinate.
#
#   *window* **scan** *option* *args*
#     This command is used to implement scanning on listboxes.
#     It has two forms, depending on *option*:
#
#        *window* **scan** **mark** *x* *y*
#            Records x and y and the current view in the listbox window; used in conjunction with later scan dragto commands.
#            Typically this command is associated with a mouse button press in the widget.
#            It returns an empty string.
#
#        *window* **scan** **dragto** *x* *y*.
#            This command computes the difference between its x and y arguments and the x and y arguments to the last
#            scan mark command for the widget.
#            It then adjusts the view by 10 times the difference in coordinates.
#            This command is typically associated with mouse motion events in the widget, to produce the effect of dragging
#            the list at high speed through the window.
#            The return value is an empty string.
#
#   *window* **selection** *option* *arg*
#     This command is used to adjust the selection within a listbox.
#     It has several forms, depending on *option*:
#
#        *window* **selection** **clear** *first* *last*
#            If any of the elements between *first* and *last* (inclusive) are selected, they will be deselected.
#            The selection state is not changed for elements outside this range.
#
#            Note: If there is only one selected index and this index is between *first* and *last*, nothing will happen.
#
#            Note: If all the selected indexes are between *first* and *last*, then every indexes will be deselected except
#                  the *last* index.
#
#            Note: Remember, one index must always be selected at all times, no exceptions.
#
#        *window* **selection** **clear** *indexList*
#            If any of the elements in *indexList* are selected, they will be deselected.
#            The selection state is not changed for elements outside this range.
#
#            Note: If there is only one selected index and this index is among the ones contained in *indexList*,
#                  nothing will happen.
#
#            Note: If all the selected indexes are among the ones contained in *indexList*, then every indexes will be
#                  deselected except the last one.
#
#            Note: Remember, one index must always be selected at all times, no exceptions.
#
#        *window* **selection** **includes** *index*
#            Returns **1** if the element indicated by *index* is currently selected, **0** if it is not.
#
#        *window* **selection** **set** *first* *last*
#            Selects all of the elements in the range between *first* and *last*, inclusive, and clears every index that are not.
#            It also give the anchor to the *last* index and will position the listbox viewport so that the *last* index will
#            be viewable.
#
#        *window* **selection** **set** *indexList*
#            Selects all of the elements in the *indexList* and clears every index that are not.
#            It also give the anchor to the last index of *indexList* and will position the listbox viewport so that the last
#            index of *indexList* will be viewable.
#
#   *window* **size**
#     Returns a decimal string indicating the total number of elements in the listbox.
#
#   *window* **state** ?*statespec*?
#     Modify or inquire the widget's dynamyc state.
#     If *statespec* is present       --> Sets the widget's dynamic state.
#                                         For each flag in *statespec*, sets the corresponding flag or clears it
#                                         if prefixed by an exclamation point.
#                                         Returns a new *statespec* indicating which flags were changed.
#
#     If *statespec* is not specified --> Returns a list of the currently enabled dynamic states.
#
#     See the [mustang intro](/wiki/commands/intro.md) wiki page to know the names of the allowed dynamic states.
#
#   *window* **style**
#     Return the style used by the widget.
#
#   *window* **xview** ?args?
#     *window* **xview**
#        Returns a list containing two elements.
#        Each element is a real fraction between **0** and **1.0**; together they describe the horizontal span
#        that is visible in the window.
#
#     *window* **xview** *index*
#        Adjusts the view in the window so that the character position given by *index* is displayed at the left edge
#        of the window.
#        Character positions are defined by the width of the character **0**.
#
#     *window* **xview** **moveto** *fraction*
#        Adjusts the view in the window so that *fraction* of the total width of the widget is off-screen to the left.
#        *Fraction* must be a fraction between **0** and **1.0**.
#
#     *window* **xview** **scroll** *number* *what*
#        This command shifts the view in the window left or right according to *number* and *what*.
#
#        *Number* must be an integer or a float, but not **0**.
#        If *number* is negative then information farther to the left becomes visible, if it is positive then information
#        farther to the right becomes visible.
#        If **0** is provided, the command will be ignored by mustang.
#
#        *what* must be either **pages** or **units**.
#        If *what* is **pages** then the view adjusts in units of nine-tenths of the *window*'s width.
#        If *what* is **units** then if *xscrollincrement* is greater than **0**, the horizontal view adjusts in units
#        of *xscrollincrement*; if *xscrollincrement* is lesser than or equal to **0**, the horizontal view adjusts in
#        units of one-tenths of the *window*'s width.
#
#   *window* **yview** ?args?
#     *window* **yview**
#        Returns a list containing two elements.
#        Each element is a real fraction between **0** and **1.0**; together they describe the vertical span that
#        is visible in the window.
#
#     *window* **yview** *index*
#        Adjusts the view in the window so that the element given by *index* is displayed at the top of the window.
#
#     *window* **yview** **moveto** *fraction*
#        Adjusts the view in the window so that *fraction* of the total height of the widget is off-screen to the top.
#        *Fraction* must be a fraction between **0** and **1.0**.
#
#     *window* **yview** **scroll** *number* *what*
#        This command shifts the view in the window up or down according to *number* and *what*.
#
#        *Number* must be an integer or a float, but not **0**.
#        If *number* is negative higher information becomes visible, if it is positive then lower information becomes
#        visible.
#        If **0** is provided, the command will be ignored by mustang.
#
#        *what* must be either **pages** or **units**.
#        If *what* is **pages** then the view adjusts in units of nine-tenths of the *window*'s height.
#        If *what* is **units** then if *yscrollincrement* is greater than **0**, the vertical view adjusts in units
#        of *yscrollincrement*; if *yscrollincrement* is lesser than or equal to **0**, the vertical view adjusts in
#        units of one-tenths of the *window*'s height.
#
#### INDICES:
#
# Many of the widget's commands for listboxes take one or more indices as arguments.
# An index specifies a particular element of the listbox, in any of the following ways:
#
#   number
#     Specifies the element as a numerical index, where **0** corresponds to the first element in the listbox.
#
#   active
#     Indicates the element that has the location cursor.
#     This element will be displayed as specified by **-activestyle** when the listbox has the keyboard focus,
#     and it is specified with the activate widget's command.
#
#   anchor
#     Indicates the anchor point for the selection, which is set anytime the user selects an element or with
#     the **selection set** command (the last selected index will be the anchor).
#
#   end
#     Indicates the end of the listbox. For most commands this refers to the last element in the listbox,
#     but for a few commands such as index and insert it refers to the element just after the last one.
#
#   @x,y
#     Indicates the element that covers the point in the listbox window specified by x and y (in pixel coordinates).
#     If no element covers that point, then the closest element to that point is used.
#
# Indexes support the same simple interpretation as for the command string index, with simple integer index arithmetic
# and indexing relative to end. In the widget's command descriptions below, arguments named *index*, *first*, and *last*
# always contain text indices in one of the above forms.
#
#### STATES:
#
# The listbox widget supports only the **normal** and **disabled** states.
#
#### STYLING OPTIONS:
#
# Default style name: **Listbox**
#
# Every listbox styleable option is supported and configurable with the [style](/wiki/commands/style.md) command.
# Valid styleable options of other widgets will be ignored.
# It is considered an error providing style options that are not managed by mustang or Tk.
#
# See the [style](/wiki/commands/style.md) wiki page to know more about styles.
#
#### BINDINGS:
#
# Mustang automatically creates several bindings for the listboxs in order to facilitate the developer work and
# augment the user experience at the same time.
#
# Much of the behavior of a listbox is determined by its **-selectmode** option, which selects one of two ways
# of dealing with the selection, **single** or **multiple**.
#
# In every selection modes, clicking on a preselected element will select the element.
# The same action can be achived using the keyboard by pressing the **spacebar**, **return** or **KP_Enter** keys.
#
# If the selection mode is *single*, only one element can be selected in the listbox at once.
# If the selection mode is *multiple*, any number of elements may be selected at once (including discontiguous ranges).
# In *multiple* mode a selected element can be deselected without affecting the other selected elements by clicking on
# it while selected (unless it's the only selected element in which case nothing happen).
#
# Clicking inside a listbox will give it focus if it has a normal state.
#
# Any time the set of selected item(s) in the listbox is updated by the user through the keyboard or mouse, the virtual
# event **ListboxSelect** will be generated. This virtual event will not be generated when adjusting the selection
# with the **window selection** command.
# It is easiest to bind to this event to be made aware of any user changes to listbox selection.
#
###### SCROLLING
#
# The following behavior will happen if the mouse pointer is over the widget (no matter if it has the focus or not).
#
# Note: A *unit* is 1/10 of a scrollable widget's visible zone relative axis or, if a scrollincrement is provided, a multiple of it.
#       See '-xscrollincrement' and '-yscrollincrement' of the relative scrollable widget for more info.
#
#       A *page* is 9/10 of a scrollable widget's visible zone relative axis.
#
# Note: Belows, when we talk about the widget's parents, we talk about it recursively.
#       Mustang will iterate all widget's parents in search of one that is scrollable and has the proper scrollbar active
#       for the relative key combination examined. If mustang finds a suitable parent, it will scroll that widget's scrollbar,
#       otherwise nothing will happen.
#
# Note: In Linux, **TouchpadScroll** events abide by the same rules of the **MouseWheel** for the X axis and the **Shift-MouseWheel**
#       for the Y axis, while **Control-TouchpadScroll** events abide by the same rules of the **Control-MouseWheel** for the X axis
#       and the **Control-Shift-MouseWheel** for the Y axis.
#
# 1.  If the widget is scrollable and it has an active vertical scrollbar, **MouseWheel** events will scroll one unit towards the top
#     or the bottom of the widget (depending on the direction of the mousewheel event).
#
#     If the widget is not scrollable but the developer have attached to it a vertical scrollbar, **MouseWheel** events will scroll
#     one unit towards the top or the bottom of the widget (depending on the direction of the mousewheel event).
#
#     In any other cases, **MouseWheel** events will try to find the innermost widget's scrollable parent with an active vertical
#     scrollbar and move that scrollbar by one unit up or down (depending on the mousewheel direction).
#     If none of the widget's parents meets the required condition, nothing will happen.
#
# 2.  If the widget is scrollable and it has an active horizontal scrollbar, **Shift-MouseWheel** events will scroll one unit towards
#     the left or the right of the widget (depending on the direction of the mousewheel event).
#
#     If the widget is not scrollable but the developer have attached to it an horizontal scrollbar, **Shift-MouseWheel** events will
#     scroll one unit towards the left or the right of the widget (depending on the direction of the mousewheel event).
#
#     In any other cases, **Shift-MouseWheel** events will try to find the innermost widget's scrollable parent with an active
#     horizontal scrollbar and move that scrollbar by one unit left or right (depending on the mousewheel direction).
#     If none of the widget's parents meets the required condition, nothing will happen.
#
# 3.  If the widget is scrollable and it has an active vertical scrollbar, **Control-MouseWheel** events will scroll one page towards
#     the top or the bottom of the widget (depending on the direction of the mousewheel event).
#
#     If the widget is not scrollable but the developer have attached to it a vertical scrollbar, **Control-MouseWheel** events will
#     scroll one page towards the top or the bottom of the widget (depending on the direction of the mousewheel event).
#
#     In any other cases, **Control-MouseWheel** events will try to find the innermost widget's scrollable parent with an active
#     vertical scrollbar and move that scrollbar by one page up or down (depending on the mousewheel direction).
#     If none of the widget's parents meets the required condition, nothing will happen.
#
# 4.  If the widget is scrollable and it has an active horizontal scrollbar, **Control-Shift-MouseWheel** events will scroll one page
#     towards the left or the right of the widget (depending on the direction of the mousewheel event).
#
#     If the widget is not scrollable but the developer have attached to it an horizontal scrollbar, **Control-Shift-MouseWheel** events
#     will scroll one page towards the left or the right of the widget (depending on the direction of the mousewheel event).
#
#     In any other cases, **Control-Shift-MouseWheel** events will try to find the innermost widget's scrollable parent with an active
#     horizontal scrollbar and move that scrollbar by one page left or right (depending on the mousewheel direction).
#     If none of the widget's parents meets the required condition, nothing will happen.
#
# 5.  **TouchpadScroll** events may happen on two different planes, horizontal and vertical.
#     These two planes may involve different widgets depending on the active scrollbars on them and on the touchpad directions.
#
#        1 - If the widget is scrollable and it has an active horizontal scrollbar, **TouchpadScroll** events along the X axis will scroll
#            one unit towards the left or the right (depending on the direction of the touchpad event).
#
#            If the widget is not scrollable but the developer have attached to it an horizontal scrollbar, **TouchpadScroll** events will
#            scroll one unit towards the left or the right of the widget (depending on the direction of the touchpad event).
#
#            In any other cases, **TouchpadScroll** events along the X axis will try to find the innermost widget's scrollable parent with
#            an active horizontal scrollbar and move that scrollbar by one unit towards the left or the right (depending on the direction
#            of the touchpad event).
#            If none of the widget's parents meets the required condition, nothing will happen on the horizontal axis.
#
#        2 - If the widget is scrollable and it has an active vertical scrollbar, **TouchpadScroll** events along the Y axis will scroll
#            one unit towards the top or the bottom (depending on the direction of the touchpad event).
#
#            If the widget is not scrollable but the developer have attached to it a vertical scrollbar, **TouchpadScroll** events will
#            scroll one unit towards the top or the bottom of the widget (depending on the direction of the touchpad event).
#
#            In any other cases, **TouchpadScroll** events along the Y axis will try to find the innermost widget's scrollable parent
#            with an active vertical scrollbar and move that scrollbar by one unit towards the top or the bottom (depending on the
#            direction of the touchpad event).
#            If none of the widget's parents meets the required condition, nothing will happen on the vertical axis.
#
# 6.  **Control-TouchpadScroll** events may happen on two different planes, horizontal and vertical.
#     These two planes may involve different widgets depending on the active scrollbars on them and on the touchpad directions.
#
#        1 - If the widget is scrollable and it has an active horizontal scrollbar, **Control-TouchpadScroll** events along the X axis
#            will scroll one page towards the left or the right (depending on the direction of the touchpad event).
#
#            If the widget is not scrollable but the developer have attached to it an horizontal scrollbar, **Control-TouchpadScroll**
#            events will scroll one page towards the left or the right of the widget (depending on the direction of the touchpad event).
#
#            In any other cases, **Control-TouchpadScroll** events along the X axis will try to find the innermost widget's scrollable
#            parent with an active horizontal scrollbar and move that scrollbar by one page towards the left or the right (depending on
#            the direction of the touchpad event).
#            If none of the widget's parents meets the required condition, nothing will happen on the horizontal axis.
#
#        2 - If the widget is scrollable and it has an active vertical scrollbar, **Control-TouchpadScroll** events along the Y axis
#            will scroll one page towards the top or the bottom (depending on the direction of the touchpad event).
#
#            If the widget is not scrollable but the developer have attached to it a vertical scrollbar, **Control-TouchpadScroll**
#            events will scroll one page towards the top or the bottom of the widget (depending on the direction of the touchpad event).
#
#            In any other cases, **Control-TouchpadScroll** events along the Y axis will try to find the innermost widget's scrollable
#            parent with an active vertical scrollbar and move that scrollbar by one page towards the top or the bottom (depending on
#            the direction of the touchpad event).
#            If none of the widget's parents meets the required condition, nothing will happen on the vertical axis.
#
# 7.  If the widget have an active vertical scrollbar (scrollable listbox) or a vertical scrollbar was linked to it by the developer
#     (simple listbox), **B1-MouseWheel** events will scroll one unit towards the top or the bottom of the widget (depending on the
#     direction of the mousewheel event) and at the same time it will select/deselect the element under the mouse pointer depending
#     on its current selection state.
#
###### INTERNAL MECHANISM:
#
# The following behavior will happen either if the widget does or does not have the focus.
#
# Note: Under virtual machines, some of the bindings shortcut keys explained below may be different depending on the virtual
#       machine program used (Parallels, VirtualBox, VMWare...), on the host machine and on the virtualized operating system in use.
#
# 1.  If the current theme follows the **clam** engine (like the 'Halo' theme) and the widget's styleable options (**-borderwidth**
#     and **-bordercolor**) allows it, everytime the mouse cursor enters the widget it will illuminate its borders to visually indicate
#     that the user is inside the widget.
#
# 2.  If the mouse is over a listbox row that is not selected, the related element will be illuminated. In mustang, this action is
#     called preselection. A preselection is only a graphical effect to aid the user and have nothing to do with the actual *selection*
#     of a listbox element.
#
#     The **-activestyle** option will determine the visual aid when the mouse is over a selected row.
#
# 3.  In *multiple* mode, **B1-Motion** events will select or deselect the elements under the mouse pointer depending on their
#     selection state.
#     In *single* mode, **B1-Motion** events will select the element under the mouse pointer and clear the previous selected element.
#
# 4.  If the mouse leaves the listbox during a **B1-Motion** event, the window scrolls away from the mouse by one unit, making
#     information visible that used to be off-screen on the side of the mouse.
#     The scrolling continues until the mouse re-enters the window, the motion stops, the button is released, or the listbox reach
#     its first or last element.
#     In order to do the scrolling, the widget must have an active vertical scrollbar or a vertical scrollbar must have been linked
#     to it by the developer.
#
# 5.  The middle mouse button may be used for scanning. If it is pressed and dragged over the listbox, the contents
#     of the listbox drag at high speed in the direction the mouse moves.
#
# The following behavior will happen if the listbox widget has the focus.
#
# 1.  The selected range can be adjusted by pressing the **Shift-Up** and **Shift-Down** keys:
#     this modifies the selection to consist of the elements between the anchor and the previous/next element, inclusive.
#     If the anchor was deselected, it will be re-selected.
#
# 2.  In *multiple* mode, **Control-a** and **Control-/** (**Command-a** in macOS) selects every element of the listbox.
#
# 3.  The **Up** or **Down** arrow key, will cause the preselected index to move up or down by one element for each keypress.
#
# 4.  The **Left** and **Right** keys move the listbox view left and right by the width of the character 0 for each keypress.
#
# 5.  The **Prior** and **Next** keys scrolls the listbox view up and down by one page (the height of the window) for each keypress.
#
# 6.  The **Control-Prior** and **Control-Next** keys scrolls the listbox view left and right by one page (the width of the window)
#     for each keypress.
#
# 7.  The **Home** and **Control-Home** keys will position the preselected index to the very first index,
#     while the **End** and **Control-End** keys will position the preselected index to to the very last index.
#
# 8.  In *multiple* mode, the **Shift-Home** keys selects all the rows from the active index (the *anchor* index) to the very first
#     element, and deselects everything else in the listbox.
#     In *single* mode, the **Shift-Home** keys selects the very first index of the listbox and it will make it as the new anchor.
#     It will also deselect the previous selected index.
#     Note that the listbox view will be scrolled if necessary to show the very first index.
#
# 9.  In *multiple* mode, the **Shift-End** keys selects all the rows from the active index (the *anchor* index) to the very last
#     element, and deselects everything else in the listbox.
#     In *single* mode, the **Shift-Home** keys selects the very last index of the listbox and it will make it as the new anchor.
#     It will also deselect the previous selected index.
#     Note that the listbox view will be scrolled if necessary to show the very last index.
#
# 10. The **Escape** key will reposition the preselected index upon the last selected index.
#
# 11. The **Tab** key will change the focus to the next focussable widget while **Shift-Tab** key will change it to the previous
#     focussable widget.
#
# There are other bindings in place for internal mechanism on the widget like **Activate/Deactivate**, **Configure**, **Destroy**,
# **Enter/Leave**, **FocusIn/FocusOut** and **Motion**, as well as **ButtonPress-1**, **B1-Motion** and **ButtonRelease-1** on
# its scrollbar objects.
#
###### ALTERNATIVE BINDINGS:
#
# Check the [event](/wiki/commands/event.md) wiki page to see alternative keystrokes in case some keys are not present in the user
# keyboard like the *Delete*, *Arrows*, *Home*, *End*, *PageUp* or *PageDown* keys.
#
#### COLOR OPTIONS:
#
# Each color option accepts colors provided in one of the following forms:
#
#   **hexadecimal colors**  --> These colors needs to be specified at **8**, **12** or **16** bits, without an *alpha*
#                               channel (transparency), in shortform (three hexadecimals) or longform (six, nine or twelve
#                               hexadecimals), with or without the **#**.
#
#                               In this form, the list should have only one or two elements.
#                               The first element indicates the color to validate and the second one (optional) indicates
#                               the hexadecimal color model (**HEX8**, **HEX12** or **HEX16**) in which the color will be
#                               translated. If only one element is provided (the hexadecimal color) its color model will be
#                               assumed to be **HEX8**.
#
#                               Note that **HEX8** can be shortened into **HEX**.
#
#                               After its validation, the color will be returned translated in its equivalent hexadecimal
#                               longform (in lowercase characters and with the **#** symbol) for the color model provided.
#
#                               See the [color model](/wiki/colormodels/index.md) wiki page to know more about color models.
#
#                               Note: Hexadecimal colors and color models are case insensitive.
#
#                               Some examples:
#
#                                    "#FFF"            --> The hexadecimal color is "#FFF".
#                                                          The color model is **HEX8**.
#
#                                                          The hexadecimal color is translated to '#ffffff'.
#
#                                    "#F0F hex12"      --> The hexadecimal color is "#F0F".
#                                                          The color model is **HEX12**.
#
#                                                          The hexadecimal color is translated to '#FFF000FFF'.
#
#                                    "#FF0000"         --> The hexadecimal color is "#FF0000".
#                                                          The color model is **HEX8**.
#
#                                                          The hexadecimal color is translated to '#ff0000'.
#
#                                    "#00FF00 hex16"   --> The hexadecimal color is "#00FF00".
#                                                          The color model is **HEX16**.
#
#                                                          The hexadecimal color is translated to '#0000ffff0000'.
#
#                                    "#000000FFF hex"  --> The hexadecimal color is "#000000FFF".
#                                                          The color model is **HEX8**.
#
#                                                          The hexadecimal color is translated to '#0000ff'.
#
#                                    "FFFF00"          --> The hexadecimal color is "FFFF00".
#                                                          The color model is **HEX8**.
#
#                                                          The hexadecimal color is translated to '#ffff00'.
#
#   **textual color names** --> These colors needs to be specified in textual form like *Azure*, *Brown*, *Dark Red*,
#                               *Magenta*, or *Light Steel Blue*.
#
#                               In this form, the list should have at least one element. More precisely:
#
#                                    colorname   --> It's the textual color name that specifies the color.
#                                                    Should always be written first. It can take more than one element of
#                                                    the list depending on how many words are needed to define it.
#
#                                                    The only color names known by mustang are specified in its palettes.
#                                                    See the [palette](/wiki/palettes/index.md) wiki page to know more about
#                                                    the allowed color names for the default **mustang** palette.
#
#                                    palette     --> Optional. Should be the name of the palette that contains the color name.
#                                                    If present, it should always be the last element of the list if the color model
#                                                    is not present, or the last but one if the color model is present.
#
#                                                    Allowed values are any palette name loaded into mustang.
#                                                    If not provided, defaults to **mustang** or return the fallback value
#                                                    if the **mustang** palette was not loaded.
#
#                                                    See the [palette](/wiki/palettes/index.md) wiki page to know more about
#                                                    the mustang palettes.
#
#                                    colormodel  --> Optional. Should be the hexadecimal color model in which the color name
#                                                    will be translated.
#                                                    If present, the color model should always be the last element of the list.
#
#                                                    Allowed values are **HEX8**, **HEX12** and **HEX16**.
#                                                    If not provided, defaults to **HEX8**.
#
#                                                    Note that **HEX8** can be shortened into **HEX**.
#
#                                                    See the [color model](/wiki/colormodels/index.md) wiki page to know more
#                                                    about color models.
#
#                               Note: Colornames, palettes and color models are case insensitive.
#
#                               Some examples:
#
#                                    "teal"                --> The color name is *teal*.
#                                                              The palette name is **mustang**.
#                                                              The color model is **HEX8**.
#
#                                                              The color name is translated to "#008080"
#
#                                    "medium violet red"   --> The color name is *medium violet red*.
#                                                              The palette name is **mustang**.
#                                                              The color model is **HEX8**.
#
#                                                              The color name is translated to "#c71585"
#
#                                    "sepia MyPalette"     --> The color name is *sepia*.
#                                                              The palette name is **MyPalette**.
#                                                              The color model is **HEX8**.
#
#                                                              Note that in this example **MyPalette** is a fictional
#                                                              palette name that have been loaded into mustang.
#
#                                                              The color name is translated to the hexadecimal color at 8 bit
#                                                              associated to the 'sepia' colorname in the palette 'MyPalette'.
#
#                                    "light coral hex16"   --> The color name is *light coral*.
#                                                              The color model is **HEX16**.
#                                                              The palette name is **mustang**.
#
#                                                              The color name is translated to "#f0f080808080"
#
#                                    "caribbean green pearl mustang hex8" --> The color name is *caribbean green pearl*.
#                                                                             The palette name is **mustang**.
#                                                                             The color model is **HEX8**.
#
#                                                                             The color name is translated to "#6ada8e"
#
#                               After its validation, the color name will be returned translated in its hexadecimal longform
#                               equivalent (in lowercase characters and with the **#** symbol) for the color model specified.
#
#   **theme color names**   --> These colors needs to be specified in textual form like like *Accent*, *Invalid*, *Highlight*,
#                               *HighlightAlternate* or *PlaceholderText*.
#
#                               In this form, the list should have only one or two elements.
#                               The first element indicates the theme color name to validate and the second one (optional)
#                               indicates the hexadecimal color model (**HEX8**, **HEX12** or **HEX16**) in which the color
#                               will be translated. If only one element is provided (the theme color name) its color model
#                               will be assumed to be **HEX8**.
#
#                               Note that **HEX8** can be shortened into **HEX**.
#
#                               After its validation, the color will be returned translated in its equivalent hexadecimal
#                               longform (in lowercase characters and with the **#** symbol) for the color model provided.
#
#                               See the [theme color](/wiki/theme_colors/index.md) wiki page to know which
#                               theme color names are allowed.
#
#                               Note: Theme colors are case sensitive.
#
#### EXAMPLE:
#
#   # Create a listbox 10x10.
#   listbox .l   -activestyle underline \
#                -borderwidth 2 \
#                    -columns 20 \
#                     -cursor arrow \
#                     -relief solid \
#                       -rows 10 \
#                 -selectmode multiple \
#                      -state normal \
#                      -style Listbox \
#                  -takefocus true \
#                     -values [list item1 \
#                                   item2 \
#                                   item3 \
#                                   item4 \
#                                   item5 \
#                                   item6 \
#                                   item7 \
#                                   item8 \
#                                   item9 \
#                                   item10 \
#                                   item11 \
#                                   item12 \
#                                   item13 \
#                                   item14 \
#                                   item15 \
#                                   item16 \
#                                   item17 \
#                                   item18 \
#                                   item19 \
#                                   item20];
#
#   # Pack the listbox and expand it in both directions.
#   pack .l  -anchor nw \
#            -expand true \
#              -fill both \
#              -padx [list 15 15] \
#              -pady [list 15 15] \
#              -side top;
#
#   # Focus the listbox.
#   focus .l
#
#   # Select the first item of the listbox.
#   .l activate 0
#   .l selection set 0
#   .l selection anchor 0
#
#   # After 3 seconds, change the accent color to orange.
#   after 3000 [list set ::ms::accent orange]
#
#   # After 6 seconds, invert the colorscheme.
#   switch -- [tk windowingsystem] {
#       aqua {
#           switch -- [wm attributes . -isdark] {
#               0   { after 6000 [list set ::ms::colorscheme dark]  }
#               1   { after 6000 [list set ::ms::colorscheme light] }
#           }
#       }
#       default { after 6000 [list set ::ms::colorscheme dark] }
#   }
package provide ::ms::listbox 0.1

######################################
##                                  ##
##     _SIMPLE_LISTBOX BINDINGS     ##
##                                  ##
######################################

# Activate/Deactivate
_bind _Simple_Listbox <Activate>   { ::ms::listbox::Pathname_Cmd %W state [list !background]; break }
_bind _Simple_Listbox <Deactivate> { ::ms::listbox::Pathname_Cmd %W state [list  background]; break }

# ButtonPress-1
_bind _Simple_Listbox <ButtonPress-1>   { ::ms::listbox::ButtonPress        %W %x %y; break }
_bind _Simple_Listbox <B1-Motion>       { ::ms::listbox::ButtonPress_Motion %W %x %y; break }
_bind _Simple_Listbox <ButtonRelease-1> { ::ms::listbox::ButtonRelease; break }

# Destroy
_bind _Simple_Listbox <Destroy> { ::ms::listbox::Destroy %W; break }

# Escape
_bind _Simple_Listbox <KeyPress-Escape> { ::ms::listbox::Escape %W; break }

# FocusIn/FocusOut
_bind _Simple_Listbox <FocusIn>  { ::ms::listbox::FocusIn  %W; break }
_bind _Simple_Listbox <FocusOut> { ::ms::listbox::FocusOut %W; break }

# Leave
_bind _Simple_Listbox <Leave> { ::ms::listbox::Leave %W; break }

# LineBottom/LineEnd
_bind _Simple_Listbox <<LineBottom>> { ::ms::listbox::End %W; break }
_bind _Simple_Listbox <<LineEnd>>    { ::ms::listbox::End %W; break }

# LineTop/LineStart
_bind _Simple_Listbox <<LineTop>>   { ::ms::listbox::Home %W; break }
_bind _Simple_Listbox <<LineStart>> { ::ms::listbox::Home %W; break }

# Motion
_bind _Simple_Listbox <Motion> { ::ms::listbox::Motion %W %x %y; break }

# Return/KP_Enter/space
_bind _Simple_Listbox <KeyPress-space>    { ::ms::listbox::Return %W; break }
_bind _Simple_Listbox <KeyPress-Return>   { ::ms::listbox::Return %W; break }
_bind _Simple_Listbox <KeyPress-KP_Enter> { ::ms::listbox::Return %W; break }

# If the widget's physical state is normal, move back or forward the active row item by one row (depending on the key pressed).
# In any other cases, try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one unit towards the top or bottom.
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Simple_Listbox <<NextLine>> { ::ms::listbox::ArrowDown %W; break }
_bind _Simple_Listbox <<PrevLine>> { ::ms::listbox::ArrowUp   %W; break }

# If the widget's physical state is normal and the widget has an active horizontal scrollbar, move one unit towards the
# right or left (depending on the key pressed).
# In any other cases, try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one unit towards the right or left.
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Simple_Listbox <<NextChar>> { ::ms::listbox::ArrowRight %W; break }
_bind _Simple_Listbox <<PrevChar>> { ::ms::listbox::ArrowLeft  %W; break }

# If the widget's physical state is normal and the widget has an active horizontal scrollbar, move one page towards the
# left or right (depending on the key pressed).
# In any other cases, try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one page towards the left, right, top or bottom.
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Simple_Listbox <<PageLeft>>  { ::ms::listbox::PageLeft  %W; break }
_bind _Simple_Listbox <<PageRight>> { ::ms::listbox::PageRight %W; break }

# If the widget's physical state is normal and the widget has an active vertical scrollbar, move one page towards the
# top or bottom (depending on the key pressed).
# In any other cases, try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one page towards the left, right, top or bottom.
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Simple_Listbox <<PageUp>>   { ::ms::listbox::PageUp   %W; break }
_bind _Simple_Listbox <<PageDown>> { ::ms::listbox::PageDown %W; break }

# Scan
_bind _Simple_Listbox <<ScanMark>>    { ::ms::ScanMark %W %x %y; break }
_bind _Simple_Listbox <<ScanDrag>>    { ::ms::ScanDrag %W %x %y; break }
_bind _Simple_Listbox <<ScanRelease>> { ::ms::ScanRelease; break }

# Select All/Select None all items.
_bind _Simple_Listbox <<SelectAll>>     { ::ms::listbox::Select_All  %W; break }
_bind _Simple_Listbox <<SelectNone>>    { ::ms::listbox::Select_None %W; break }

# If the widget's physical state is normal, start selecting from the active item row towards the top or bottom.
_bind _Simple_Listbox <<SelectNextLine>> { ::ms::listbox::Shift_ArrowDown %W; break }
_bind _Simple_Listbox <<SelectPrevLine>> { ::ms::listbox::Shift_ArrowUp   %W; break }

# If the widget's physical state is normal, start selecting from the active item row to the very first or last item.
_bind _Simple_Listbox <<SelectLineEnd>>   { ::ms::listbox::Shift_End  %W; break }
_bind _Simple_Listbox <<SelectLineStart>> { ::ms::listbox::Shift_Home %W; break }

_bind _Simple_Listbox <<SelectLineBottom>> { ::ms::listbox::Shift_End  %W; break }
_bind _Simple_Listbox <<SelectLineTop>>    { ::ms::listbox::Shift_Home %W; break }

# Disable the following bindings to prevent Tk to fire them up:
_bind _Simple_Listbox <<Copy>>                 { break }
_bind _Simple_Listbox <Control-KeyPress-space> { break }
_bind _Simple_Listbox <<NextWord>>             { break }
_bind _Simple_Listbox <<PrevWord>>             { break }

# Tab/Shift-Tab keys

# For cycling widgets (forward and backward).
_bind _Simple_Listbox <KeyPress-Tab>       { ::tk::TabToWindow [tk_focusNext %W]; break }
_bind _Simple_Listbox <Shift-KeyPress-Tab> { ::tk::TabToWindow [tk_focusPrev %W]; break }

# For cycling notebook tabs (forward and backward).
_bind _Simple_Listbox <Control-KeyPress-Tab>       { ::ms::notebook::Traverse_Cycle_Tab %W +1; break }
_bind _Simple_Listbox <Control-Shift-KeyPress-Tab> { ::ms::notebook::Traverse_Cycle_Tab %W -1; break }

# Note: Some OS's define a goofy <Shift-Tab>/<Control-Shift-Tab> keysym.

# Check the windowing system.
switch -- $::ms::data(windowingsystem) {
    aqua -
    x11  {
        # This is needed for XFree86 systems and macOS.
        _bind _Simple_Listbox <ISO_Left_Tab>         { ::tk::TabToWindow [tk_focusPrev %W]; break }
        _bind _Simple_Listbox <Control-ISO_Left_Tab> { ::ms::notebook::Traverse_Cycle_Tab %W -1; break }

        # This seems to be correct on *some* HP systems.
        _bind _Simple_Listbox <hpBackTab>         { ::tk::TabToWindow [tk_focusPrev %W]; break }
        _bind _Simple_Listbox <Control-hpBackTab> { ::ms::notebook::Traverse_Cycle_Tab %W -1; break }
    }
}

# Mousewheel and Touchpad

# Note: The simple listbox is build without any scrollbar but it doesn't mean that a scrollbar cannot
#       be linked to it by the developer.

# If a vertical scrollbar is present (and linked with the listbox widget), move the listbox object by one
# unit up or down (depending on the mousewheel direction).
# Otherwise, try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one unit up or down (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Simple_Listbox <MouseWheel> { ::ms::Scroll_Widget_Y %W %D units; break }

# If an horizontal scrollbar is present (and linked with the listbox widget), move the listbox object by one
# unit left or right (depending on the mousewheel direction).
# Otherwise, try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one unit left or right (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Simple_Listbox <Shift-MouseWheel> { ::ms::Scroll_Widget_X %W %D units; break }

# If a vertical scrollbar is present (and linked with the listbox widget), select/deselect rows by scrolling
# (depending on their current selection states) and at the same time holding down the left mouse button.
_bind _Simple_Listbox <B1-MouseWheel> { ::ms::listbox::ButtonPress_MouseWheel %W %D %x %y; break }

# If a vertical scrollbar is present (and linked with the listbox widget), move the listbox object by one
# page up or down (depending on the  mousewheel direction).
# Otherwise, try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one page up or down (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Simple_Listbox <Control-MouseWheel> { ::ms::Scroll_Widget_Y %W %D pages; break }

# If an horizontal scrollbar is present (and linked with the listbox widget), move the listbox object by one
# page left or right (depending on the mousewheel direction).
# Otherwise, try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one page left or right (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Simple_Listbox <Control-Shift-MouseWheel> { ::ms::Scroll_Widget_X %W %D pages; break }

# Note: **TouchpadScroll** and **Control-TouchpadScroll** only works on Windows and macOS.
#       On Linux they will be ignored and touchpads movements will be processed as mousewheel events.

# This binding movement will happen on two different planes, horizontal (1) and vertical (2).
# These two planes may involve different widgets depending on the active scrollbars on them and on the
# touchpad direction.
#   1 - If an horizontal scrollbar is present (and linked with the listbox widget), move the listbox object
#       by one unit left or right (depending on the touchpad direction).
#       Otherwise, try to find the innermost widget's scrollable parent with an active horizontal scrollbar
#       and move that scrollbar by one unit left or right (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the horizontal axis.
#
#   2 - If a vertical scrollbar is present (and linked with the listbox widget), move the listbox object
#       by one unit up or down (depending on the touchpad direction).
#       Otherwise, try to find the innermost widget's scrollable parent with an active vertical scrollbar
#       and move that scrollbar by one unit up or down (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the vertical axis.
_bind _Simple_Listbox <TouchpadScroll> { ::ms::Touchpad_Widget %W %# %D units; break }

# This binding movement will happen on two different planes, horizontal (1) and vertical (2).
# These two planes may involve different widgets depending on the active scrollbars on them and on the
# touchpad direction.
#   1 - If an horizontal scrollbar is present (and linked with the listbox widget), move the listbox object
#       by one page left or right (depending on the touchpad direction).
#       Otherwise, try to find the innermost widget's scrollable parent with an active horizontal scrollbar
#       and move that scrollbar by one page left or right (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the horizontal axis.
#
#   2 - If a vertical scrollbar is present (and linked with the listbox widget), move the listbox object by
#       one page up or down (depending on the touchpad direction).
#       Otherwise, try to find the innermost widget's scrollable parent with an active vertical scrollbar
#       and move that scrollbar by one page up or down (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the vertical axis.
_bind _Simple_Listbox <Control-TouchpadScroll> { ::ms::Touchpad_Widget %W %# %D pages; break }

####################################
##                                ##
##     _HULL_LISTBOX BINDINGS     ##
##                                ##
####################################

# Activate/Deactivate
_bind _Hull_Listbox <Activate>   { ::ms::listbox::Pathname_Cmd %W state [list !background]; break }
_bind _Hull_Listbox <Deactivate> { ::ms::listbox::Pathname_Cmd %W state [list  background]; break }

# Contextual menu
_bind _Hull_Listbox <<ContextMenu>> { ::ms::Show_ContextMenu %W %X %Y shell; break }

# Destroy
_bind _Hull_Listbox <Destroy> { ::ms::listbox::Destroy %W; break }

# Mousewheel and Touchpad

# Try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one unit up or down (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Hull_Listbox <MouseWheel> { ::ms::Scroll_Parent_Y %W %D units; break }

# Try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one unit left or right (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Hull_Listbox <Shift-MouseWheel> { ::ms::Scroll_Parent_X %W %D units; break }

# Try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one page up or down (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Hull_Listbox <Control-MouseWheel> { ::ms::Scroll_Parent_Y %W %D pages; break }

# Try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one page left or right (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Hull_Listbox <Control-Shift-MouseWheel> { ::ms::Scroll_Parent_X %W %D pages; break }

# Note: **TouchpadScroll** and **Control-TouchpadScroll** only works on Windows and macOS.
#       On Linux they will be ignored and touchpads movements will be processed as mousewheel events.

# This binding movement will happen on two different planes, horizontal (1) and vertical (2).
# These two planes may involve different widgets depending on the active scrollbars on them and on the
# touchpad direction.
#   1 - Try to find the innermost widget's scrollable parent with an active horizontal scrollbar
#       and move that scrollbar by one unit left or right (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the horizontal axis.
#
#   2 - Try to find the innermost widget's scrollable parent with an active vertical scrollbar
#       and move that scrollbar by one unit up or down (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the vertical axis.
_bind _Hull_Listbox <TouchpadScroll> { ::ms::Touchpad_Parent %W %# %D units; break }

# This binding movement will happen on two different planes, horizontal (1) and vertical (2).
# These two planes may involve different widgets depending on the active scrollbars on them and on the
# touchpad direction.
#   1 - Try to find the innermost widget's scrollable parent with an active horizontal scrollbar
#       and move that scrollbar by one page left or right (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the horizontal axis.
#
#   2 - Try to find the innermost widget's scrollable parent with an active vertical scrollbar
#       and move that scrollbar by one page up or down (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the vertical axis.
_bind _Hull_Listbox <Control-TouchpadScroll> { ::ms::Touchpad_Parent %W %# %D pages; break }

##########################################
##                                      ##
##     _SCROLLABLE_LISTBOX BINDINGS     ##
##                                      ##
##########################################

# Activate/Deactivate
_bind _Scrollable_Listbox <Activate>   { ::ms::listbox::Pathname_Cmd [_winfo parent %W] state [list !background]; break }
_bind _Scrollable_Listbox <Deactivate> { ::ms::listbox::Pathname_Cmd [_winfo parent %W] state [list  background]; break }

# ButtonPress-1
_bind _Scrollable_Listbox <ButtonPress-1>   { ::ms::listbox::ButtonPress        [_winfo parent %W] %x %y; break }
_bind _Scrollable_Listbox <B1-Motion>       { ::ms::listbox::ButtonPress_Motion [_winfo parent %W] %x %y; break }
_bind _Scrollable_Listbox <ButtonRelease-1> { ::ms::listbox::ButtonRelease; break }

# Configure
_bind _Scrollable_Listbox <Configure> { ::ms::listbox::Scrollbar_Update [_winfo parent %W]; break }

# Escape
_bind _Scrollable_Listbox <KeyPress-Escape> { ::ms::listbox::Escape [_winfo parent %W]; break }

# FocusIn/FocusOut
_bind _Scrollable_Listbox <FocusIn>  { ::ms::listbox::FocusIn  [_winfo parent %W]; break }
_bind _Scrollable_Listbox <FocusOut> { ::ms::listbox::FocusOut [_winfo parent %W]; break }

# Leave
_bind _Scrollable_Listbox <Leave> { ::ms::listbox::Leave [_winfo parent %W]; break }

# LineBottom/LineEnd.
_bind _Scrollable_Listbox <<LineBottom>> { ::ms::listbox::End [_winfo parent %W]; break }
_bind _Scrollable_Listbox <<LineEnd>>    { ::ms::listbox::End [_winfo parent %W]; break }

# LineTop/LineStart
_bind _Scrollable_Listbox <<LineTop>>   { ::ms::listbox::Home [_winfo parent %W]; break }
_bind _Scrollable_Listbox <<LineStart>> { ::ms::listbox::Home [_winfo parent %W]; break }

# Motion
_bind _Scrollable_Listbox <Motion> { ::ms::listbox::Motion [_winfo parent %W] %x %y; break }

# Return/KP_Enter/space
_bind _Scrollable_Listbox <KeyPress-space>    { ::ms::listbox::Return [_winfo parent %W]; break }
_bind _Scrollable_Listbox <KeyPress-Return>   { ::ms::listbox::Return [_winfo parent %W]; break }
_bind _Scrollable_Listbox <KeyPress-KP_Enter> { ::ms::listbox::Return [_winfo parent %W]; break }

# If the widget's physical state is normal, move back or forward the active row item by one row (depending on the key pressed).
# In any other cases, try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one unit towards the top or bottom.
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Scrollable_Listbox <<NextLine>> { ::ms::listbox::ArrowDown [_winfo parent %W]; break }
_bind _Scrollable_Listbox <<PrevLine>> { ::ms::listbox::ArrowUp   [_winfo parent %W]; break }

# If the widget's physical state is normal and the widget has an active horizontal scrollbar, move one unit towards the
# right or left (depending on the key pressed).
# In any other cases, try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one unit towards the right or left.
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Scrollable_Listbox <<NextChar>> { ::ms::listbox::ArrowRight [_winfo parent %W]; break }
_bind _Scrollable_Listbox <<PrevChar>> { ::ms::listbox::ArrowLeft  [_winfo parent %W]; break }

# If the widget's physical state is normal and the widget has an active horizontal scrollbar, move one page towards the
# left or right (depending on the key pressed).
# In any other cases, try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one page towards the left, right, top or bottom.
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Scrollable_Listbox <<PageLeft>>  { ::ms::listbox::PageLeft  [_winfo parent %W]; break }
_bind _Scrollable_Listbox <<PageRight>> { ::ms::listbox::PageRight [_winfo parent %W]; break }

# If the widget's physical state is normal and the widget has an active vertical scrollbar, move one page towards the
# top or bottom (depending on the key pressed).
# In any other cases, try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one page towards the left, right, top or bottom.
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Scrollable_Listbox <<PageUp>>   { ::ms::listbox::PageUp   [_winfo parent %W]; break }
_bind _Scrollable_Listbox <<PageDown>> { ::ms::listbox::PageDown [_winfo parent %W]; break }

# Scan
_bind _Scrollable_Listbox <<ScanMark>>    { ::ms::ScanMark [_winfo parent %W] %x %y; break }
_bind _Scrollable_Listbox <<ScanDrag>>    { ::ms::ScanDrag [_winfo parent %W] %x %y; break }
_bind _Scrollable_Listbox <<ScanRelease>> { ::ms::ScanRelease; break }

# Select/Unselect all items.
_bind _Scrollable_Listbox <<SelectAll>>     { ::ms::listbox::Select_All  [_winfo parent %W]; break }
_bind _Scrollable_Listbox <<SelectNone>>    { ::ms::listbox::Select_None [_winfo parent %W]; break }

# If the widget's physical state is normal, start selecting from the active item row towards the top or bottom.
_bind _Scrollable_Listbox <<SelectNextLine>> { ::ms::listbox::Shift_ArrowDown [_winfo parent %W]; break }
_bind _Scrollable_Listbox <<SelectPrevLine>> { ::ms::listbox::Shift_ArrowUp   [_winfo parent %W]; break }

# If the widget's physical state is normal, start selecting from the active item row to the very first or last item.
_bind _Scrollable_Listbox <<SelectLineEnd>>   { ::ms::listbox::Shift_End  [_winfo parent %W]; break }
_bind _Scrollable_Listbox <<SelectLineStart>> { ::ms::listbox::Shift_Home [_winfo parent %W]; break }

_bind _Scrollable_Listbox <<SelectLineBottom>> { ::ms::listbox::Shift_End  [_winfo parent %W]; break }
_bind _Scrollable_Listbox <<SelectLineTop>>    { ::ms::listbox::Shift_Home [_winfo parent %W]; break }

# Disable the following bindings to prevent Tk to fire them up:
_bind _Scrollable_Listbox <<Copy>>                 { break }
_bind _Scrollable_Listbox <Control-KeyPress-space> { break }
_bind _Scrollable_Listbox <<NextWord>>             { break }
_bind _Scrollable_Listbox <<PrevWord>>             { break }

# Tab/Shift-Tab keys

# For cycling widgets (forward and backward).
_bind _Scrollable_Listbox <KeyPress-Tab>       { ::tk::TabToWindow [tk_focusNext [_winfo parent %W]]; break }
_bind _Scrollable_Listbox <Shift-KeyPress-Tab> { ::tk::TabToWindow [tk_focusPrev [_winfo parent %W]]; break }

# For cycling notebook tabs (forward and backward).
_bind _Scrollable_Listbox <Control-KeyPress-Tab>       { ::ms::notebook::Traverse_Cycle_Tab [_winfo parent %W] +1; break }
_bind _Scrollable_Listbox <Control-Shift-KeyPress-Tab> { ::ms::notebook::Traverse_Cycle_Tab [_winfo parent %W] -1; break }

# Note: Some OS's define a goofy <Shift-Tab>/<Control-Shift-Tab> keysym.

# Check the windowing system.
switch -- $::ms::data(windowingsystem) {
    aqua -
    x11  {
        # This is needed for XFree86 systems and macOS.
        _bind _Scrollable_Listbox <ISO_Left_Tab>         { ::tk::TabToWindow [tk_focusPrev [_winfo parent %W]]; break }
        _bind _Scrollable_Listbox <Control-ISO_Left_Tab> { ::ms::notebook::Traverse_Cycle_Tab [_winfo parent %W] -1; break }

        # This seems to be correct on *some* HP systems.
        _bind _Scrollable_Listbox <hpBackTab>         { ::tk::TabToWindow [tk_focusPrev [_winfo parent %W]]; break }
        _bind _Scrollable_Listbox <Control-hpBackTab> { ::ms::notebook::Traverse_Cycle_Tab [_winfo parent %W] -1; break }
    }
}

# Mousewheel and Touchpad

# If the widget's vertical scrollbar is active, move the listbox object by one unit up or down
# (depending on the mousewheel direction).
# Otherwise, try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one unit up or down (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Scrollable_Listbox <MouseWheel> { ::ms::Scroll_Widget_Y [_winfo parent %W] %D units; break }

# If the widget's horizontal scrollbar is active, move the listbox object by one unit left or right
# (depending on the mousewheel direction).
# Otherwise, try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one unit left or right (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Scrollable_Listbox <Shift-MouseWheel> { ::ms::Scroll_Widget_X [_winfo parent %W] %D units; break }

# If the widget's vertical scrollbar is active, select/deselect rows by scrolling (depending on their current
# selection states) and at the same time holding down the left mouse button.
_bind _Scrollable_Listbox <B1-MouseWheel> { ::ms::listbox::ButtonPress_MouseWheel [_winfo parent %W] %D %x %y; break }

# If the widget's vertical scrollbar is active, move the listbox object by one page up or down
# (depending on the mousewheel direction).
# Otherwise, try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one page up or down (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Scrollable_Listbox <Control-MouseWheel> { ::ms::Scroll_Widget_Y [_winfo parent %W] %D pages; break }

# If the widget's horizontal scrollbar is active, move the listbox object by one page left or right
# (depending on the mousewheel direction).
# Otherwise, try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one page left or right (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Scrollable_Listbox <Control-Shift-MouseWheel> { ::ms::Scroll_Widget_X [_winfo parent %W] %D pages; break }

# Note: **TouchpadScroll** and **Control-TouchpadScroll** only works on Windows and macOS.
#       On Linux they will be ignored and touchpads movements will be processed as mousewheel events.

# This binding movement will happen on two different planes, horizontal (1) and vertical (2).
# These two planes may involve different widgets depending on the active scrollbars on them and on the
# touchpad direction.
#   1 - If the widget's horizontal scrollbar is active, move the listbox object by one unit left or right
#       (depending on the touchpad direction).
#       Otherwise, try to find the innermost widget's scrollable parent with an active horizontal scrollbar
#       and move that scrollbar by one unit left or right (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the horizontal axis.
#
#   2 - If the widget's vertical scrollbar is active, move the listbox object by one unit up or down
#       (depending on the touchpad direction).
#       Otherwise, try to find the innermost widget's scrollable parent with an active vertical scrollbar
#       and move that scrollbar by one unit up or down (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the vertical axis.
_bind _Scrollable_Listbox <TouchpadScroll> { ::ms::Touchpad_Widget [_winfo parent %W] %# %D units; break }

# This binding movement will happen on two different planes, horizontal (1) and vertical (2).
# These two planes may involve different widgets depending on the active scrollbars on them and on the
# touchpad direction.
#   1 - If the widget's horizontal scrollbar is active, move the listbox object by one page left or right
#       (depending on the touchpad direction).
#       Otherwise, try to find the innermost widget's scrollable parent with an active horizontal scrollbar
#       and move that scrollbar by one page left or right (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the horizontal axis.
#
#   2 - If the widget's vertical scrollbar is active, move the listbox object by one page up or down
#       (depending on the touchpad direction).
#       Otherwise, try to find the innermost widget's scrollable parent with an active vertical scrollbar
#       and move that scrollbar by one page up or down (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the vertical axis.
_bind _Scrollable_Listbox <Control-TouchpadScroll> { ::ms::Touchpad_Widget [_winfo parent %W] %# %D pages; break }

###########################################
##                                       ##
##     _X_SCROLLBAR_LISTBOX BINDINGS     ##
##                                       ##
###########################################

# ButtonPress-1
_bind _X_Scrollbar_Listbox <B1-Motion>       { ::ms::listbox::Scrollbar_Drag        [_winfo parent %W] horizontal %x %y; break }
_bind _X_Scrollbar_Listbox <ButtonPress-1>   { ::ms::listbox::Scrollbar_ButtonPress [_winfo parent %W] horizontal %x %y; break }
_bind _X_Scrollbar_Listbox <ButtonRelease-1> { ::ms::listbox::Scrollbar_ButtonRelease; break }

# Mousewheel and Touchpad

# Move the listbox object by one unit left or right (depending on the mousewheel direction).
_bind _X_Scrollbar_Listbox <MouseWheel> { ::ms::Scroll_Widget_X [_winfo parent %W] %D units; break }

# Move the listbox object by one page left or right (depending on the mousewheel direction).
_bind _X_Scrollbar_Listbox <Control-MouseWheel> { ::ms::Scroll_Widget_X [_winfo parent %W] %D pages; break }

# Note: **TouchpadScroll** and **Control-TouchpadScroll** only works on Windows and macOS.
#       On Linux they will be ignored and touchpads movements will be processed as mousewheel events.

# Move the listbox object by one unit left or right (depending on the touchpad direction).
_bind _X_Scrollbar_Listbox <TouchpadScroll> { ::ms::Touchpad_Widget_X [_winfo parent %W] %# %D units; break }

# Move the listbox object by one page left or right (depending on the touchpad direction).
_bind _X_Scrollbar_Listbox <Control-TouchpadScroll> { ::ms::Touchpad_Widget_X [_winfo parent %W] %# %D pages; break }

###########################################
##                                       ##
##     _Y_SCROLLBAR_LISTBOX BINDINGS     ##
##                                       ##
###########################################

# ButtonPress-1
_bind _Y_Scrollbar_Listbox <B1-Motion>       { ::ms::listbox::Scrollbar_Drag        [_winfo parent %W] vertical %x %y; break }
_bind _Y_Scrollbar_Listbox <ButtonPress-1>   { ::ms::listbox::Scrollbar_ButtonPress [_winfo parent %W] vertical %x %y; break }
_bind _Y_Scrollbar_Listbox <ButtonRelease-1> { ::ms::listbox::Scrollbar_ButtonRelease; break }

# Mousewheel and Touchpad

# Move the listbox object by one unit up or down (depending on the mousewheel direction).
_bind _Y_Scrollbar_Listbox <MouseWheel> { ::ms::Scroll_Widget_Y [_winfo parent %W] %D units; break }

# Move the listbox object by one page up or down (depending on the mousewheel direction).
_bind _Y_Scrollbar_Listbox <Control-MouseWheel> { ::ms::Scroll_Widget_Y [_winfo parent %W] %D pages; break }

# Note: **TouchpadScroll** and **Control-TouchpadScroll** only works on Windows and macOS.
#       On Linux they will be ignored and touchpads movements will be processed as mousewheel events.

# Move the listbox object by one unit up or down (depending on the touchpad direction).
_bind _Y_Scrollbar_Listbox <TouchpadScroll> { ::ms::Touchpad_Widget_Y [_winfo parent %W] %# %D units; break }

# Move the listbox object by one page up or down (depending on the touchpad direction).
_bind _Y_Scrollbar_Listbox <Control-TouchpadScroll> { ::ms::Touchpad_Widget_Y [_winfo parent %W] %# %D pages; break }

################################################
##                                            ##
##     _X_FAKE_SCROLLBAR_LISTBOX BINDINGS     ##
##                                            ##
################################################

# Activate/Deactivate
_bind _X_Fake_Scrollbar_Listbox <Activate>   { ::ms::listbox::Pathname_Cmd [_winfo parent %W] state [list !background]; break }
_bind _X_Fake_Scrollbar_Listbox <Deactivate> { ::ms::listbox::Pathname_Cmd [_winfo parent %W] state [list  background]; break }

# Contextual menu
_bind _X_Fake_Scrollbar_Listbox <<ContextMenu>> { ::ms::Show_ContextMenu [_winfo parent %W] %X %Y shell; break }

# Try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one unit up or down (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _X_Fake_Scrollbar_Listbox <MouseWheel> { ::ms::Scroll_Parent_Y [_winfo parent %W] %D units; break }

# Try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one unit left or right (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _X_Fake_Scrollbar_Listbox <Shift-MouseWheel> { ::ms::Scroll_Parent_X [_winfo parent %W] %D units; break }

# Try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one page up or down (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _X_Fake_Scrollbar_Listbox <Control-MouseWheel> { ::ms::Scroll_Parent_Y [_winfo parent %W] %D pages; break }

# Try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one page left or right (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _X_Fake_Scrollbar_Listbox <Control-Shift-MouseWheel> { ::ms::Scroll_Parent_X [_winfo parent %W] %D pages; break }

# Note: **TouchpadScroll** and **Control-TouchpadScroll** only works on Windows and macOS.
#       On Linux they will be ignored and touchpads movements will be processed as mousewheel events.

# This binding movement will happen on two different planes, horizontal (1) and vertical (2).
# These two planes may involve different widgets depending on the active scrollbars on them and on the
# touchpad direction.
#   1 - Try to find the innermost widget's scrollable parent with an active horizontal scrollbar
#       and move that scrollbar by one unit left or right (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the horizontal axis.
#
#   2 - Try to find the innermost widget's scrollable parent with an active vertical scrollbar
#       and move that scrollbar by one unit up or down (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the vertical axis.
_bind _X_Fake_Scrollbar_Listbox <TouchpadScroll> { ::ms::Touchpad_Parent [_winfo parent %W] %# %D units; break }

# This binding movement will happen on two different planes, horizontal (1) and vertical (2).
# These two planes may involve different widgets depending on the active scrollbars on them and on the
# touchpad direction.
#   1 - Try to find the innermost widget's scrollable parent with an active horizontal scrollbar
#       and move that scrollbar by one page left or right (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the horizontal axis.
#
#   2 - Try to find the innermost widget's scrollable parent with an active vertical scrollbar
#       and move that scrollbar by one page up or down (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the vertical axis.
_bind _X_Fake_Scrollbar_Listbox <Control-TouchpadScroll> { ::ms::Touchpad_Parent [_winfo parent %W] %# %D pages; break }

################################################
##                                            ##
##     _Y_FAKE_SCROLLBAR_LISTBOX BINDINGS     ##
##                                            ##
################################################

# Activate/Deactivate
_bind _Y_Fake_Scrollbar_Listbox <Activate>   { ::ms::listbox::Pathname_Cmd [_winfo parent %W] state [list !background]; break }
_bind _Y_Fake_Scrollbar_Listbox <Deactivate> { ::ms::listbox::Pathname_Cmd [_winfo parent %W] state [list  background]; break }

# Contextual menu
_bind _Y_Fake_Scrollbar_Listbox <<ContextMenu>> { ::ms::Show_ContextMenu [_winfo parent %W] %X %Y shell; break }

# Try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one unit up or down (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Y_Fake_Scrollbar_Listbox <MouseWheel> { ::ms::Scroll_Parent_Y [_winfo parent %W] %D units; break }

# Try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one unit left or right (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Y_Fake_Scrollbar_Listbox <Shift-MouseWheel> { ::ms::Scroll_Parent_X [_winfo parent %W] %D units; break }

# Try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one page up or down (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Y_Fake_Scrollbar_Listbox <Control-MouseWheel> { ::ms::Scroll_Parent_Y [_winfo parent %W] %D pages; break }

# Try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one page left or right (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Y_Fake_Scrollbar_Listbox <Control-Shift-MouseWheel> { ::ms::Scroll_Parent_X [_winfo parent %W] %D pages; break }

# Note: **TouchpadScroll** and **Control-TouchpadScroll** only works on Windows and macOS.
#       On Linux they will be ignored and touchpads movements will be processed as mousewheel events.

# This binding movement will happen on two different planes, horizontal (1) and vertical (2).
# These two planes may involve different widgets depending on the active scrollbars on them and on the
# touchpad direction.
#   1 - Try to find the innermost widget's scrollable parent with an active horizontal scrollbar
#       and move that scrollbar by one unit left or right (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the horizontal axis.
#
#   2 - Try to find the innermost widget's scrollable parent with an active vertical scrollbar
#       and move that scrollbar by one unit up or down (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the vertical axis.
_bind _Y_Fake_Scrollbar_Listbox <TouchpadScroll> { ::ms::Touchpad_Parent [_winfo parent %W] %# %D units; break }

# This binding movement will happen on two different planes, horizontal (1) and vertical (2).
# These two planes may involve different widgets depending on the active scrollbars on them and on the
# touchpad direction.
#   1 - Try to find the innermost widget's scrollable parent with an active horizontal scrollbar
#       and move that scrollbar by one page left or right (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the horizontal axis.
#
#   2 - Try to find the innermost widget's scrollable parent with an active vertical scrollbar
#       and move that scrollbar by one page up or down (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the vertical axis.
_bind _Y_Fake_Scrollbar_Listbox <Control-TouchpadScroll> { ::ms::Touchpad_Parent [_winfo parent %W] %# %D pages; break }

# Create the mustang **listbox** package.
namespace eval ::ms::listbox {
    # Set the 'non-styleable' listbox option list.
    set ::ms::listbox(non_styleable,options) [list activestyle \
                                                   class \
                                                   exportselection \
                                                   scrollable \
                                                   selectmode \
                                                   state \
                                                   style \
                                                   takefocus \
                                                   values \
                                                   xscrollcommand \
                                                   yscrollcommand];

    # Set the 'styleable' listbox option list.
    set ::ms::listbox(styleable,options) [list background \
                                               bordercolor \
                                               borderwidth \
                                               columns \
                                               cursor \
                                               font \
                                               foreground \
                                               justify \
                                               preselectbackground \
                                               preselectforeground \
                                               relief \
                                               rows \
                                               selectbackground \
                                               selectborderwidth \
                                               selectforeground \
                                               shellbackground];

    # Set the default 'non-styleable' listbox options values.
    set ::ms::default(listbox,activestyle)     underline
    set ::ms::default(listbox,class)           Listbox
    set ::ms::default(listbox,exportselection) 0
    set ::ms::default(listbox,scrollable)      false
    set ::ms::default(listbox,selectmode)      single
    set ::ms::default(listbox,state)           normal
    set ::ms::default(listbox,style)           Listbox
    set ::ms::default(listbox,takefocus)       1
    set ::ms::default(listbox,values)          {}
    set ::ms::default(listbox,xscrollcommand)  {}
    set ::ms::default(listbox,yscrollcommand)  {}

    # Note: The default 'styleable' listbox options values are always defined inside the current theme.
}

# Rename the original Tk **listbox** command.
rename listbox _listbox

# Create an alias for the mustang **listbox** command.
interp alias {} listbox {} ::ms::listbox::Command

############################
##                        ##
##     WIDGET COMMAND     ##
##                        ##
############################

## Command
#
# Replace the Tk **listbox** widget's command.
#
# Where:
#
# window   Should be the widget's pathname address to create.
#          This address should be unique and all the parents addresses should exists already.
#          *Window* can either be a real or short address.
#
# args     Should be one or more option-value pairs to configure various aspects of the widget.
#          Any acceptable widget's options may be specified.
#          See 'WIDGET OPTIONS' above for more info.
#
# Returns the pathname of the new window created.
proc ::ms::listbox::Command { window { args "" } } {
    # Get the caller information.
    set caller_info [info frame -1]

    # Check the 'window' address and set its real and short addresses.
    set addresses  [::ms::Check_Widget_Address $window $caller_info]
    set w          [lindex $addresses 0]
    set short_addr [lindex $addresses 1]
    set type       [lindex $addresses 2]

    # Check that the widget's 'args' forms a valid 'option/value' list.
    switch -- [expr { [llength $args]%2 }] {
        0   {
            # Remove any duplicated options (retain only the last ones).
            set args [lsort -increasing -stride 2 -index 0 -unique $args]

            ###############################################
            ##                                           ##
            ##     INITIALIZE THE WIDGET'S VARIABLES     ##
            ##                                           ##
            ###############################################

            # Set the default widget's (not styleable) options.
            set ::ms::default($w,activestyle)     $::ms::default(listbox,activestyle)
            set ::ms::default($w,class)           $::ms::default(listbox,class)
            set ::ms::default($w,exportselection) $::ms::default(listbox,exportselection)
            set ::ms::default($w,scrollable)      $::ms::default(canvas,scrollable)
            set ::ms::default($w,selectmode)      $::ms::default(listbox,selectmode)
            set ::ms::default($w,state)           $::ms::default(listbox,state)
            set ::ms::default($w,style)           $::ms::default(listbox,style)
            set ::ms::default($w,takefocus)       $::ms::default(listbox,takefocus)
            set ::ms::default($w,values)          $::ms::default(listbox,values)
            set ::ms::default($w,xscrollcommand)  $::ms::default(listbox,xscrollcommand)
            set ::ms::default($w,yscrollcommand)  $::ms::default(listbox,yscrollcommand)

            # Set the current widget's (not styleable) options.
            set ::ms::current($w,activestyle)     $::ms::default(listbox,activestyle)
            set ::ms::current($w,class)           $::ms::default(listbox,class)
            set ::ms::current($w,exportselection) $::ms::default(listbox,exportselection)
            set ::ms::current($w,scrollable)      $::ms::default(canvas,scrollable)
            set ::ms::current($w,selectmode)      $::ms::default(listbox,selectmode)
            set ::ms::current($w,state)           $::ms::default(listbox,state)
            set ::ms::current($w,style)           $::ms::default(listbox,style)
            set ::ms::current($w,takefocus)       $::ms::default(listbox,takefocus)
            set ::ms::current($w,values)          $::ms::default(listbox,values)
            set ::ms::current($w,xscrollcommand)  $::ms::default(listbox,xscrollcommand)
            set ::ms::current($w,yscrollcommand)  $::ms::default(listbox,yscrollcommand)

            # Set some widget's variables needed for internal mechanisms.
            set ::ms::data($w,classtype) listbox
            set ::ms::data($w,statespec) $::ms::data(statespec,normal)
            set ::ms::data($w,scrollx)   off
            set ::ms::data($w,scrolly)   off

            # Set each styleable option to be managed by Tk.
            #
            # Note: developer --> The 'option' will be managed directly by the developer and will not follow
            #                     the relative style indications, mappings included.
            #
            #       Tk        --> The 'option' will be managed directly by Tk by following the relative
            #                     style indications, mappings included (unless stated otherwise in the 'option' info).
            #
            #       Each styleable option will always start as managed by Tk.
            #
            #       Once a styleable option is set to be managed by the developer, it will not be possible
            #       to change it back to be managed by Tk.
            #
            #       To make a listbox styleable option managed by the developer, just set your desired value
            #       for that option through the create or configure command, like:
            #
            #           **listbox** *window* **-background** red
            #       or
            #           *window* **configure** **-background** red
            set ::ms::managed_by($w,background)          Tk
            set ::ms::managed_by($w,bordercolor)         Tk
            set ::ms::managed_by($w,borderwidth)         Tk
            set ::ms::managed_by($w,columns)             Tk
            set ::ms::managed_by($w,cursor)              Tk
            set ::ms::managed_by($w,font)                Tk
            set ::ms::managed_by($w,foreground)          Tk
            set ::ms::managed_by($w,justify)             Tk
            set ::ms::managed_by($w,preselectbackground) Tk
            set ::ms::managed_by($w,preselectforeground) Tk
            set ::ms::managed_by($w,relief)              Tk
            set ::ms::managed_by($w,rows)                Tk
            set ::ms::managed_by($w,selectbackground)    Tk
            set ::ms::managed_by($w,selectborderwidth)   Tk
            set ::ms::managed_by($w,selectforeground)    Tk
            set ::ms::managed_by($w,shellbackground)     Tk

            #################################################
            ##                                             ##
            ##     CHECK THE WIDGET'S OPTIONS PROVIDED     ##
            ##                                             ##
            #################################################

            # Check the remaining options, if any.
            foreach { option value } $args {
                switch -- $option {
                    -activestyle {
                        set value [string tolower $value]
                        switch -- $value {
                            dotbox    -
                            none      -
                            underline { set ::ms::current($w,activestyle) $value }
                        }
                    }
                    -background {
                        set value [::ms::Check_Color $value invalid]
                        switch -- $value {
                            invalid { continue }
                        }

                        set ::ms::current($w,background)    $value
                        set ::ms::managed_by($w,background) developer
                    }
                    -bordercolor {
                        set value [::ms::Check_Color $value invalid]
                        switch -- $value {
                            invalid { continue }
                        }

                        set ::ms::current($w,bordercolor)    $value
                        set ::ms::managed_by($w,bordercolor) developer
                    }
                    -borderwidth {
                        set value [::ms::Check_Measure $value invalid]
                        switch -- $value {
                            invalid { continue }
                        }

                        set ::ms::current($w,borderwidth)    $value
                        set ::ms::managed_by($w,borderwidth) developer
                    }
                    -class { set ::ms::current($w,class) $value }
                    -columns {
                        switch -- [string is integer -strict $value] {
                            1   {
                                set ::ms::current($w,columns)    $value
                                set ::ms::managed_by($w,columns) developer
                            }
                        }
                    }
                    -cursor {
                        set value [string tolower $value]
                        if { ($value eq "") || ($value in $::ms::machine(os,cursors)) } {
                            set ::ms::current($w,cursor)    $value
                            set ::ms::managed_by($w,cursor) developer
                        }
                    }
                    -exportselection {
                        switch -nocase -- $value {
                            0        -
                            no       -
                            off      -
                            false    -
                            disabled { set ::ms::current($w,exportselection) 0 }
                            1        -
                            yes      -
                            on       -
                            true     -
                            enabled  { set ::ms::current($w,exportselection) 1 }
                        }
                    }
                    -font {
                        if { $value in [font names] } {
                            set ::ms::current($w,font)    $value
                            set ::ms::managed_by($w,font) developer
                        }
                    }
                    -foreground {
                        set value [::ms::Check_Color $value invalid]
                        switch -- $value {
                            invalid { continue }
                        }

                        set ::ms::current($w,foreground)    $value
                        set ::ms::managed_by($w,foreground) developer
                    }
                    -justify {
                        set value [string tolower $value]
                        switch -- $value {
                            center -
                            left   -
                            right  {
                                set ::ms::current($w,justify)    $value
                                set ::ms::managed_by($w,justify) developer
                            }
                        }
                    }
                    -preselectbackground {
                        set value [::ms::Check_Color $value invalid]
                        switch -- $value {
                            invalid { continue }
                        }

                        set ::ms::current($w,preselectbackground)    $value
                        set ::ms::managed_by($w,preselectbackground) developer
                    }
                    -preselectforeground {
                        set value [::ms::Check_Color $value invalid]
                        switch -- $value {
                            invalid { continue }
                        }

                        set ::ms::current($w,preselectforeground)    $value
                        set ::ms::managed_by($w,preselectforeground) developer
                    }
                    -relief {
                        set value [string tolower $value]
                        switch -- $value {
                            flat   -
                            groove -
                            raised -
                            ridge  -
                            solid  -
                            sunken {
                                set ::ms::current($w,relief)    $value
                                set ::ms::managed_by($w,relief) developer
                            }
                        }
                    }
                    -rows {
                        switch -- [string is integer -strict $value] {
                            1   {
                                set ::ms::current($w,rows)    $value
                                set ::ms::managed_by($w,rows) developer
                            }
                        }
                    }
                    -scrollable {
                        switch -nocase -- $value {
                            0        -
                            no       -
                            off      -
                            false    -
                            disabled { set ::ms::current($w,scrollable) false }
                            1        -
                            yes      -
                            on       -
                            true     -
                            enabled  { set ::ms::current($w,scrollable) true }
                        }
                    }
                    -selectbackground {
                        set value [::ms::Check_Color $value invalid]
                        switch -- $value {
                            invalid { continue }
                        }

                        set ::ms::current($w,selectbackground)    $value
                        set ::ms::managed_by($w,selectbackground) developer
                    }
                    -selectborderwidth {
                        set value [::ms::Check_Measure $value invalid]
                        switch -- $value {
                            invalid { continue }
                        }

                        set ::ms::current($w,selectborderwidth)    $value
                        set ::ms::managed_by($w,selectborderwidth) developer
                    }
                    -selectforeground {
                        set value [::ms::Check_Color $value invalid]
                        switch -- $value {
                            invalid { continue }
                        }

                        set ::ms::current($w,selectforeground)    $value
                        set ::ms::managed_by($w,selectforeground) developer
                    }
                    -selectmode {
                        set value [string tolower $value]
                        switch -- $value {
                            multiple -
                            single   { set ::ms::current($w,selectmode) $value }
                        }
                    }
                    -shellbackground {
                        set value [::ms::Check_Color $value invalid]
                        switch -- $value {
                            invalid { continue }
                        }

                        set ::ms::current($w,shellbackground)    $value
                        set ::ms::managed_by($w,shellbackground) developer
                    }
                    -state {
                        set value [string tolower $value]
                        switch -- $value {
                            disabled {
                                set ::ms::current($w,state) disabled

                                # Set the widget's dynamic state to 'disabled'
                                set ::ms::data($w,statespec) [lreplace $::ms::data($w,statespec) 3 3 "disabled"]
                            }
                            normal { set ::ms::current($w,state) normal }
                        }
                    }
                    -style {
                        if { $value in $::ms::style($::ms::theme) } {
                            set ::ms::current($w,style) $value
                        }
                    }
                    -takefocus {
                        switch -nocase -- $value {
                            0        -
                            no       -
                            off      -
                            false    -
                            disabled { set ::ms::current($w,takefocus) 0 }
                            1        -
                            yes      -
                            on       -
                            true     -
                            enabled  { set ::ms::current($w,takefocus) 1 }
                        }
                    }
                    -values { set ::ms::current($w,values) $value }
                    -xscrollcommand {
                        switch -- [llength $value] {
                            2   { set ::ms::current($w,xscrollcommand) $value }
                        }
                    }
                    -yscrollcommand {
                        switch -- [llength $value] {
                            2   { set ::ms::current($w,yscrollcommand) $value }
                        }
                    }
                }
            }

            # Set the default value for each styleable option and if the option is managed by Tk, set also its current value.
            foreach option $::ms::listbox(styleable,options) {
                set ::ms::default($w,$option) $::ms::styleopt($::ms::theme,Listbox,$option)

                switch -- $::ms::managed_by($w,$option) {
                    Tk  {
                        switch -- [info exists ::ms::styleopt($::ms::theme,$::ms::current($w,style),$option)] {
                            0   { set ::ms::current($w,$option) $::ms::default($w,$option) }
                            1   { set ::ms::current($w,$option) $::ms::styleopt($::ms::theme,$::ms::current($w,style),$option) }
                        }
                    }
                }
            }

            # Check the widget's physical state and set the takefocus and cursor accordingly.
            switch -- $::ms::current($w,state) {
                disabled {
                    set cursor    arrow
                    set takefocus 0
                }
                normal {
                    set cursor    $::ms::current($w,cursor)
                    set takefocus $::ms::current($w,takefocus)
                }
            }

            ###############################
            ##                           ##
            ##     CREATE THE WIDGET     ##
            ##                           ##
            ###############################

            # Note: 'borderwidth', 'columns', 'cursor', 'font', 'justify', 'relief' and 'rows'
            #       are not allowed to change if the statespec changes.

            # background
            switch -- $::ms::managed_by($w,background) {
                developer { set ::ms::data($w,background) $::ms::current($w,background) }
                Tk        { set ::ms::data($w,background) [_ttk_style lookup $::ms::current($w,style) -background $::ms::data($w,statespec) $::ms::default($w,background)] }
            }

            # bordercolor
            switch -- $::ms::managed_by($w,bordercolor) {
                developer { set ::ms::data($w,bordercolor) $::ms::current($w,bordercolor) }
                Tk        { set ::ms::data($w,bordercolor) [_ttk_style lookup $::ms::current($w,style) -bordercolor $::ms::data($w,statespec) $::ms::default($w,bordercolor)] }
            }

            # foreground
            switch -- $::ms::managed_by($w,foreground) {
                developer { set ::ms::data($w,foreground) $::ms::current($w,foreground) }
                Tk        { set ::ms::data($w,foreground) [_ttk_style lookup $::ms::current($w,style) -foreground $::ms::data($w,statespec) $::ms::default($w,foreground)] }
            }

            # preselectbackground
            switch -- $::ms::managed_by($w,preselectbackground) {
                developer { set ::ms::data($w,preselectbackground) $::ms::current($w,preselectbackground) }
                Tk        { set ::ms::data($w,preselectbackground) [_ttk_style lookup $::ms::current($w,style) -preselectbackground $::ms::data($w,statespec) $::ms::default($w,preselectbackground)] }
            }

            # preselectforeground
            switch -- $::ms::managed_by($w,preselectforeground) {
                developer { set ::ms::data($w,preselectforeground) $::ms::current($w,preselectforeground) }
                Tk        { set ::ms::data($w,preselectforeground) [_ttk_style lookup $::ms::current($w,style) -preselectforeground $::ms::data($w,statespec) $::ms::default($w,preselectforeground)] }
            }

            # selectbackground
            switch -- $::ms::managed_by($w,selectbackground) {
                developer { set ::ms::data($w,selectbackground) $::ms::current($w,selectbackground) }
                Tk        { set ::ms::data($w,selectbackground) [_ttk_style lookup $::ms::current($w,style) -selectbackground $::ms::data($w,statespec) $::ms::default($w,selectbackground)] }
            }

            # selectborderwidth
            switch -- $::ms::managed_by($w,selectborderwidth) {
                developer { set ::ms::data($w,selectborderwidth) $::ms::current($w,selectborderwidth) }
                Tk        { set ::ms::data($w,selectborderwidth) [_ttk_style lookup $::ms::current($w,style) -selectborderwidth $::ms::data($w,statespec) $::ms::default($w,selectborderwidth)] }
            }

            # selectforeground
            switch -- $::ms::managed_by($w,selectforeground) {
                developer { set ::ms::data($w,selectforeground) $::ms::current($w,selectforeground) }
                Tk        { set ::ms::data($w,selectforeground) [_ttk_style lookup $::ms::current($w,style) -selectforeground $::ms::data($w,statespec) $::ms::default($w,selectforeground)] }
            }

            # Set the listbox options.
            set listbox_options [list        -activestyle $::ms::current($w,activestyle) \
                                              -background $::ms::data($w,background) \
                                                  -cursor $cursor \
                                         -exportselection $::ms::current($w,exportselection) \
                                      -disabledforeground $::ms::data($w,foreground) \
                                                    -font $::ms::current($w,font) \
                                              -foreground $::ms::data($w,foreground) \
                                                  -height $::ms::current($w,rows) \
                                                 -justify $::ms::current($w,justify) \
                                            -listvariable ::ms::current($w,values) \
                                        -selectbackground $::ms::data($w,selectbackground) \
                                       -selectborderwidth $::ms::data($w,selectborderwidth) \
                                        -selectforeground $::ms::data($w,selectforeground) \
                                              -selectmode $::ms::current($w,selectmode) \
                                                 -setgrid 0 \
                                                   -state $::ms::current($w,state) \
                                               -takefocus $takefocus \
                                                   -width $::ms::current($w,columns)];

            # Note: The '-bordercolor' option is not understanded by Tk listboxes, but is made available trough
            #       a carefull use of the '-borderwidth', '-highlightbackground', '-highlightcolor',
            #       '-highlightthickness' and '-relief' options in a way that make the bordercolor option behave
            #       like it behaves in other widgets that understands the bordercolor.

            # Check the 'relief' type.
            switch -- $::ms::current($w,relief) {
                flat  -
                solid {
                    lappend listbox_options         -borderwidth 0 \
                                            -highlightbackground $::ms::data($w,bordercolor) \
                                                 -highlightcolor $::ms::data($w,bordercolor) \
                                             -highlightthickness $::ms::current($w,borderwidth) \
                                                         -relief flat;
                }
                default {
                    lappend listbox_options         -borderwidth $::ms::current($w,borderwidth) \
                                            -highlightbackground $::ms::data($w,background) \
                                                 -highlightcolor $::ms::data($w,background) \
                                             -highlightthickness 0 \
                                                         -relief $::ms::current($w,relief);
                }
            }

            # Check if the widget is scrollable or not.
            switch -- $::ms::current($w,scrollable) {
                false {
                    ############################
                    ##                        ##
                    ##     SIMPLE LISTBOX     ##
                    ##                        ##
                    ############################

                    #####################
                    ##                 ##
                    ##     LISTBOX     ##
                    ##                 ##
                    #####################

                    # Note: Tk listboxes don't understands styles, at least not natively.
                    #       No internal styles needs to be created.

                    # Add the provided 'xscrollcommand' and 'yscrollcommand' data.
                    lappend listbox_options -xscrollcommand $::ms::current($w,xscrollcommand) \
                                            -yscrollcommand $::ms::current($w,yscrollcommand);

                    # Create the widget.
                    _listbox $w {*}$listbox_options

                    # Set the widget's toplevel.
                    set ::ms::addr($w,toplevel) [_winfo toplevel $w]

                    ######################
                    ##                  ##
                    ##     BINDINGS     ##
                    ##                  ##
                    ######################

                    # Note: Differently than most other widgets, the listbox widget doesn't have a '-class' option in Tk.
                    #       If a different class than 'Listbox' is provided, we need to adapt the bindtags.

                    # Set the new bindtags for the listbox object.
                    switch -- $::ms::current($w,class) {
                        Listbox { _bindtags $w [list $w _Simple_Listbox $::ms::addr($w,toplevel) all] }
                        default { _bindtags $w [list $w $::ms::current($w,class) _Simple_Listbox $::ms::addr($w,toplevel) all] }
                    }

                    #####################
                    ##                 ##
                    ##     CLOSING     ##
                    ##                 ##
                    #####################

                    # Set the widget's real address relative to its short address, 'short_addr'.
                    set ::ms::addr($short_addr,real) $w

                    # Set the widget's short addresses relative to its real address, 'w'.
                    set ::ms::addr($w,short) $short_addr

                    # Add the widget's short address into the list of all available short addresses.
                    lappend ::ms::addr(shorts) $short_addr

                    # Set the border object (where the 'Enter' and 'Leave' event will happen).
                    set ::ms::addr($w,border) $w

                    # Set the actual widget's real address (the widget that the developer was intended to build).
                    set ::ms::addr($w,widget) $w
                }
                true {
                    ################################
                    ##                            ##
                    ##     SCROLLABLE LISTBOX     ##
                    ##                            ##
                    ################################

                    # Remove any provided or default 'xscrollcommand' or 'yscrollcommand' values and substitute them with the empty string.
                    set ::ms::current($w,xscrollcommand) ""
                    set ::ms::current($w,yscrollcommand) ""

                    ##################
                    ##              ##
                    ##     HULL     ##
                    ##              ##
                    ##################

                    # Set the hull object style name.
                    set ::ms::style($w,hull) [string cat "_sb=" $::ms::current($w,shellbackground) \
                                                         ".TFrame"];

                    # If needed, create the hull object style name.
                    if { $::ms::style($w,hull) ni $::ms::style($::ms::theme,created_by_mustang) } {
                        _ttk_style configure $::ms::style($w,hull) -background $::ms::current($w,shellbackground)

                        # Add the hull object style name to the theme styles list created by mustang.
                        lappend ::ms::style($::ms::theme,created_by_mustang) $::ms::style($w,hull)
                    }

                    # Initialize the hull object mapping.
                    set mapping [list ]

                    # shellbackground
                    switch -- $::ms::managed_by($w,shellbackground) {
                        developer { lappend mapping -background [list pressed $::ms::current($w,shellbackground)] }
                        Tk  {
                            # Check if a 'shellbackground' mapping exists for '::ms::current($w,style)'.
                            switch -- [info exists ::ms::stylemap($::ms::theme,$::ms::current($w,style),shellbackground)] {
                                1   { lappend mapping -background $::ms::stylemap($::ms::theme,$::ms::current($w,style),shellbackground) }
                            }
                        }
                    }

                    # If needed, create the hull object mapping.
                    if { $mapping ni $::ms::stylemap($::ms::theme,created_by_mustang) } {
                        _ttk_style map $::ms::style($w,hull) {*}$mapping

                        # Add the hull object mapping to the stylemap list containing all the mappings
                        # created by mustang for the current theme.
                        lappend ::ms::stylemap($::ms::theme,created_by_mustang) $mapping
                    }

                    # Create the hull object.
                    _ttk_frame $w -borderwidth 0 \
                                        -class TFrame \
                                       -cursor arrow \
                                       -height 0 \
                                      -padding 0 \
                                       -relief flat \
                                        -style $::ms::style($w,hull) \
                                    -takefocus 0 \
                                        -width 0;

                    # Set the widget's toplevel.
                    set ::ms::addr($w,toplevel) [_winfo toplevel $w]

                    #####################
                    ##                 ##
                    ##     LISTBOX     ##
                    ##                 ##
                    #####################

                    # Note: Tk listboxes don't understands styles, at least not natively.
                    #       No internal styles needs to be created.

                    # Add the internal 'xscrollcommand' and 'yscrollcommand' data.
                    lappend listbox_options -xscrollcommand [list $w.x set] \
                                            -yscrollcommand [list $w.y set];

                    # Create the widget.
                    _listbox $w.listbox {*}$listbox_options

                    # Grid the listbox object.
                    _grid $w.listbox -column 0 \
                                       -padx 0 \
                                       -pady 0 \
                                        -row 0 \
                                     -sticky nesw;

                    #######################
                    ##                   ##
                    ##     SCROLLBAR     ##
                    ##                   ##
                    #######################

                    # Create the horizontal scrollbar address.
                    _ttk_scrollbar $w.x     -class TScrollbar \
                                          -command [list $w.listbox xview] \
                                           -cursor arrow \
                                           -orient horizontal \
                                            -style TScrollbar \
                                        -takefocus 0;

                    # Create the vertical scrollbar address.
                    _ttk_scrollbar $w.y     -class TScrollbar \
                                          -command [list $w.listbox yview] \
                                           -cursor arrow \
                                           -orient vertical \
                                            -style TScrollbar \
                                        -takefocus 0;

                    # Create the fake horizontal scrollbar.
                    _ttk_frame $w.fake_x -borderwidth 0 \
                                               -class TFrame \
                                              -cursor arrow \
                                              -height $::ms::size($::ms::theme,scrollbar) \
                                             -padding 0 \
                                              -relief flat \
                                               -style $::ms::style($w,hull) \
                                           -takefocus 0 \
                                               -width 0;

                    # Create the fake vertical scrollbar.
                    _ttk_frame $w.fake_y -borderwidth 0 \
                                               -class TFrame \
                                              -cursor arrow \
                                              -height 0 \
                                             -padding 0 \
                                              -relief flat \
                                               -style $::ms::style($w,hull) \
                                           -takefocus 0 \
                                               -width $::ms::size($::ms::theme,scrollbar);

                    # Grid the fake scrollbars.
                    _grid $w.fake_x -column 0 \
                                      -padx [list 0  0] \
                                      -pady [list 8p 0] \
                                       -row 1 \
                                    -sticky we;

                    _grid $w.fake_y -column 1 \
                                      -padx [list 8p 0] \
                                      -pady [list 0  0] \
                                       -row 0 \
                                    -sticky ns;

                    ######################
                    ##                  ##
                    ##     BINDINGS     ##
                    ##                  ##
                    ######################

                    # Note: Differently than most other widgets, the listbox widget doesn't have a '-class' option in Tk.
                    #       If a different class than 'Listbox' is provided, we need to adapt the bindtags.

                    # Set the new bindtags for the hull object.
                    _bindtags $w [list $w _Hull_Listbox TFrame $::ms::addr($w,toplevel) all]

                    # Set the new bindtags for the listbox object.
                    switch -- $::ms::current($w,class) {
                        Listbox { _bindtags $w.listbox [list $w.listbox _Scrollable_Listbox Listbox $::ms::addr($w,toplevel) all] }
                        default { _bindtags $w.listbox [list $w.listbox $::ms::current($w,class) _Scrollable_Listbox Listbox $::ms::addr($w,toplevel) all] }
                    }

                    # Set the new bindtags for the horizontal and vertical scrollbar objects.
                    _bindtags $w.x [list $w.x _X_Scrollbar_Listbox TScrollbar $::ms::addr($w,toplevel) all]
                    _bindtags $w.y [list $w.y _Y_Scrollbar_Listbox TScrollbar $::ms::addr($w,toplevel) all]

                    # Set the new bindtags for the fake horizontal and vertical scrollbar objects.
                    _bindtags $w.fake_x [list $w.fake_x _X_Fake_Scrollbar_Listbox TFrame $::ms::addr($w,toplevel) all]
                    _bindtags $w.fake_y [list $w.fake_y _Y_Fake_Scrollbar_Listbox TFrame $::ms::addr($w,toplevel) all]

                    #####################
                    ##                 ##
                    ##     CLOSING     ##
                    ##                 ##
                    #####################

                    # Configure the internal widget's rows and columns.
                    _grid rowconfigure    $w [list 0] -weight 1
                    _grid columnconfigure $w [list 0] -weight 1

                    # Set the widget's real address relative to its short address, 'short_addr'.
                    set ::ms::addr($short_addr,real) $w

                    # Set the widget's short addresses relative to their real address, 'w'.
                    # They will all point to the widget's hull object short address.
                    set ::ms::addr($w,short)         $short_addr
                    set ::ms::addr($w.fake_x,short)  $short_addr
                    set ::ms::addr($w.fake_y,short)  $short_addr
                    set ::ms::addr($w.listbox,short) $short_addr
                    set ::ms::addr($w.x,short)       $short_addr
                    set ::ms::addr($w.y,short)       $short_addr

                    # Add the widget's short address into the list of all available short addresses.
                    lappend ::ms::addr(shorts) $short_addr

                    # Set the border object (where the 'Enter' and 'Leave' event will happen).
                    set ::ms::addr($w,border) $w.listbox

                    # Set the actual widget's real address (the widget that the developer was intended to build).
                    set ::ms::addr($w,widget) $w.listbox

                    # Add the widget's real address to the megawidget addresses list.
                    lappend ::ms::addr(megawidgets) $w

                    # Add the widget's real address to the scrollable megawidget addresses list.
                    lappend ::ms::addr(megawidgets,scrollable) $w
                }
            }

            ############################################
            ##                                        ##
            ##     COLOR THE INDEXES IF NECESSARY     ##
            ##                                        ##
            ############################################

            # Check if the widget has values.
            switch -- [llength $::ms::current($w,values)] {
                0   {
                    set ::ms::data($w,preselected_index) ""
                    set ::ms::data($w,selected_indexes)  [list ]
                }
                default {
                    # Check if the widget is scrollable or not.
                    switch -- $::ms::current($w,scrollable) {
                        false { set address $w }
                        true  { set address $w.listbox }
                    }

                    # Select the first index by coloring it with the 'selected' colors.
                    $address itemconfigure 0 -background $::ms::data($w,selectbackground) \
                                             -foreground $::ms::data($w,selectforeground);

                    # Update the selected indexes list.
                    set ::ms::data($w,selected_indexes) [list 0]

                    # Set the 'preselected' index.
                    set ::ms::data($w,preselected_index) 0

                    # Set the 'anchor' index.
                    $address selection anchor 0

                    # Set the active style.
                    $address configure -activestyle $::ms::current($w,activestyle)

                    # Activate the 'preselected' index.
                    $address activate 0

                    # Adjust the listbox viewport so that the 'preselected' index will be viewable.
                    $address see 0
                }
            }

            #####################
            ##                 ##
            ##     CLOSING     ##
            ##                 ##
            #####################

            # Hide the widget's pathcommand.
            interp hide {} $w

            # Create an alias for the widget's pathcommand.
            lappend ::ms::data($w,token) [interp alias {} $w {} ::ms::listbox::Pathname_Cmd $w]

            # If needed, create an alias for the widget's short address pathcommand.
            if { $short_addr ne $w } {
                lappend ::ms::data($w,token) [interp alias {} $short_addr {} ::ms::listbox::Pathname_Cmd $w]
            }

            # Add the widget's real address to the listbox widgets real address list.
            lappend ::ms::addr(listbox,classtype) $w

            # If needed, add '::ms::current($w,class)' to the available class list.
            if { $::ms::current($w,class) ni $::ms::data(classes) } {
                lappend ::ms::data(classes) $::ms::current($w,class)
            }

            # Add the widget's real address to the class list that contains all the available real address
            # with class '::ms::current($w,class)'.
            lappend ::ms::class($::ms::current($w,class),addrs) $w

            # Add the widget's real address to the style list that contains all the listbox classtype real address
            # with style '::ms::current($w,style)'.
            lappend ::ms::style($::ms::current($w,style),listbox,addrs) $w

            # If needed, add '::ms::current($w,style)' to the style list that contains all the available styles
            # for the listbox classtype.
            if { $::ms::current($w,style) ni $::ms::style(listbox,classtype) } {
                lappend ::ms::style(listbox,classtype) $::ms::current($w,style)
            }

            # Depending on the address type provided, return the widget's real or short address.
            switch -- $type {
                real  { return $w }
                short { return $short_addr }
            }
        }
        default { ::ms::Error "Invalid number of arguments." $caller_info }
    }
}

#####################################
##                                 ##
##     WIDGET PATHNAME COMMAND     ##
##                                 ##
#####################################

## Pathname_Cmd
#
# This procedure replaces the Tk widget's real address command.
#
# Where:
#
# w      Should be the widget's real address involved.
#
# cmd    Should be the widget's command to use.
#        The aliased command will provided this data.
#
# args   Contains the options needed by the 'cmd', if any.
#        The aliased command will provided this data.
#
# Returned values depends on the 'cmd' provided.
proc ::ms::listbox::Pathname_Cmd { w cmd args } {
    # Get the caller information.
    set caller_info [info frame -1]

    # Synopsis:
    #
    # *window* **bbox** *index*
    # *window* **cget** *option*
    # *window* **configure** ?*option*? ?*value*? ?*option* *value*? ... ?*option* *value*?
    # *window* **curselection**
    # *window* **delete** *index*
    # *window* **delete** *first* *last*
    # *window* **get** *first* *last*
    # *window* **get** *index*
    # *window* **identify** ?**element**? *x* *y*
    # *window* **index** *index*
    # *window* **insert** *index* *element* ?*element*? ... ?*element*?
    # *window* **instate** *statespec* ?*script*?
    # *window* **nearest** *y*
    # *window* **scan** **mark** *x* *y*
    # *window* **scan** **dragto** *x* *y*
    # *window* **see** *index*
    # *window* **selection** **clear** *first* *last*
    # *window* **selection** **clear** *indexList*
    # *window* **selection** **includes** *index*
    # *window* **selection** **set** *first* *last*
    # *window* **selection** **set** *indexList*
    # *window* **size**
    # *window* **state** ?*statespec*?
    # *window* **style**
    # *window* **xview**
    # *window* **xview** *index*
    # *window* **xview** **moveto** *fraction*
    # *window* **xview** **scroll** *number* *what*
    # *window* **yview**
    # *window* **yview** *index*
    # *window* **yview** **moveto** *fraction*
    # *window* **yview** **scroll** *number* *what*

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false { set address [list interp invokehidden {} $w] }
        true  { set address [list $w.listbox] }
    }

    # Check the command provided.
    switch -- $cmd {
        bbox {
            # Synopsis:
            #
            # *window* **bbox**  *index*
            switch -- [llength $args] {
                1   {
                    set index $args

                    # Check if there are items associated to the listbox.
                    switch -- [llength $::ms::current($w,values)] {
                        0   { return "" }
                    }

                    # Get the listbox size.
                    set size [{*}$address size]

                    # Check if 'index' is the special word 'end'.
                    switch -nocase -- $index {
                        end     { set index [expr { $size-1 }] }
                        default {
                            # Check that 'index' is a positive integer value.
                            switch -- [string is integer -strict $index] {
                                0   {
                                    try {
                                        {*}$address index $index
                                    } on error {} {
                                        ::ms::Error "Invalid index, '$index'." $caller_info
                                    } on ok { result } {
                                        set index $result
                                    }
                                }
                                1   {
                                    if { $index < 0 } {
                                        set index 0
                                    } elseif { $index >= $size } {
                                        set index [expr { $size-1 }]
                                    }
                                }
                            }
                        }
                    }

                    # Execute the command.
                    return [{*}$address bbox $index]
                }
                default { ::ms::Error "Invalid number of arguments." $caller_info }
            }
        }
        cget {
            # Synopsis:
            #
            # *window* **cget** *option*
            switch -- [llength $args] {
                1   {
                    set option [string range $args 1 end]

                    # Check the 'option' provided.
                    if { ($option in $::ms::listbox(non_styleable,options)) || ($option in $::ms::listbox(styleable,options)) } {
                        # Execute the command.
                        return $::ms::current($w,$option)
                    } else {
                        ::ms::Error "Invalid option, '$args'." $caller_info
                    }
                }
                default { ::ms::Error "Invalid number of arguments." $caller_info }
            }
        }
        configure {
            # Synopsis:
            #
            # *window* **configure**
            # *window* **configure** *option*
            # *window* **configure** *option* *value* ?*option* *value*? ... ?*option* *value*?
            switch -- [llength $args] {
                0   {
                    # Synopsis:
                    #
                    # *window* **configure**

                    # 'non-styleable' options.
                    foreach option $::ms::listbox(non_styleable,options) {
                        lappend result [list $option $::ms::default($w,$option) $::ms::current($w,$option)]
                    }

                    # 'styleable' options.
                    foreach option $::ms::listbox(styleable,options) {
                        lappend result [list $option $::ms::default($w,$option) $::ms::current($w,$option)]
                    }

                    # Execute the command.
                    return [lsort -dictionary -increasing -index 0 $result]
                }
                1   {
                    # Synopsis:
                    #
                    # *window* **configure** *option*
                    set option [string range $args 1 end]

                    # Check the 'option' provided.
                    if { ($option in $::ms::listbox(non_styleable,options)) || ($option in $::ms::listbox(styleable,options)) } {
                        # Execute the command.
                        return [list $::ms::default($w,$option) $::ms::current($w,$option)]
                    } else {
                        ::ms::Error "Invalid option, '$args'." $caller_info
                    }
                }
                default {
                    # Synopsis:
                    #
                    # *window* **configure** *option* *value* ?*option* *value*? ... ?*option* *value*?

                    # Check that the command's 'args' forms a valid 'option/value' list.
                    switch -- [expr { [llength $args]%2 }] {
                        0   {
                            # Remove any duplicated options (retain only the last ones).
                            set args [lsort -increasing -stride 2 -index 0 -unique $args]

                            ##################################################
                            ##                                              ##
                            ##     CHECK THE CONFIGURE OPTIONS PROVIDED     ##
                            ##                                              ##
                            ##################################################

                            # Check the remaining widget's options, if any.
                            foreach { option value } $args {
                                switch -- $option {
                                    -activestyle {
                                        set value [string tolower $value]
                                        switch -- $value {
                                            dotbox    -
                                            none      -
                                            underline { set ::ms::current($w,activestyle) $value }
                                        }
                                    }
                                    -background {
                                        set value [::ms::Check_Color $value invalid]
                                        switch -- $value {
                                            invalid { continue }
                                        }

                                        set ::ms::current($w,background)    $value
                                        set ::ms::managed_by($w,background) developer
                                    }
                                    -bordercolor {
                                        set value [::ms::Check_Color $value invalid]
                                        switch -- $value {
                                            invalid { continue }
                                        }

                                        set ::ms::current($w,bordercolor)    $value
                                        set ::ms::managed_by($w,bordercolor) developer
                                    }
                                    -borderwidth {
                                        set value [::ms::Check_Measure $value invalid]
                                        switch -- $value {
                                            invalid { continue }
                                        }

                                        set ::ms::current($w,borderwidth)    $value
                                        set ::ms::managed_by($w,borderwidth) developer
                                    }
                                    -class {}
                                    -columns {
                                        switch -- [string is integer -strict $value] {
                                            1   {
                                                set ::ms::current($w,columns)    $value
                                                set ::ms::managed_by($w,columns) developer
                                            }
                                        }
                                    }
                                    -cursor {
                                        set value [string tolower $value]
                                        if { ($value eq "") || ($value in $::ms::machine(os,cursors)) } {
                                            set ::ms::current($w,cursor)    $value
                                            set ::ms::managed_by($w,cursor) developer
                                        }
                                    }
                                    -exportselection {
                                        switch -nocase -- $value {
                                            0        -
                                            no       -
                                            off      -
                                            false    -
                                            disabled { set ::ms::current($w,exportselection) 0 }
                                            1        -
                                            yes      -
                                            on       -
                                            true     -
                                            enabled  { set ::ms::current($w,exportselection) 1 }
                                        }
                                    }
                                    -font {
                                        if { $value in [font names] } {
                                            set ::ms::current($w,font)    $value
                                            set ::ms::managed_by($w,font) developer
                                        }
                                    }
                                    -foreground {
                                        set value [::ms::Check_Color $value invalid]
                                        switch -- $value {
                                            invalid { continue }
                                        }

                                        set ::ms::current($w,foreground)    $value
                                        set ::ms::managed_by($w,foreground) developer
                                    }
                                    -justify {
                                        set value [string tolower $value]
                                        switch -- $value {
                                            center  -
                                            left    -
                                            right   {
                                                set ::ms::current($w,justify)    $value
                                                set ::ms::managed_by($w,justify) developer
                                            }
                                        }
                                    }
                                    -preselectbackground {
                                        set value [::ms::Check_Color $value invalid]
                                        switch -- $value {
                                            invalid { continue }
                                        }

                                        set ::ms::current($w,preselectbackground)    $value
                                        set ::ms::managed_by($w,preselectbackground) developer
                                    }
                                    -preselectforeground {
                                        set value [::ms::Check_Color $value invalid]
                                        switch -- $value {
                                            invalid { continue }
                                        }

                                        set ::ms::current($w,preselectforeground)    $value
                                        set ::ms::managed_by($w,preselectforeground) developer
                                    }
                                    -relief {
                                        set value [string tolower $value]
                                        switch -- $value {
                                            flat    -
                                            groove  -
                                            raised  -
                                            ridge   -
                                            solid   -
                                            sunken  {
                                                set ::ms::current($w,relief)    $value
                                                set ::ms::managed_by($w,relief) developer
                                            }
                                        }
                                    }
                                    -rows {
                                        switch -- [string is integer -strict $value] {
                                            1   {
                                                set ::ms::current($w,rows)    $value
                                                set ::ms::managed_by($w,rows) developer
                                            }
                                        }
                                    }
                                    -scrollable {}
                                    -selectbackground {
                                        set value [::ms::Check_Color $value invalid]
                                        switch -- $value {
                                            invalid { continue }
                                        }

                                        set ::ms::current($w,selectbackground)    $value
                                        set ::ms::managed_by($w,selectbackground) developer
                                    }
                                    -selectborderwidth {
                                        set value [::ms::Check_Measure $value invalid]
                                        switch -- $value {
                                            invalid { continue }
                                        }

                                        set ::ms::current($w,selectborderwidth)    $value
                                        set ::ms::managed_by($w,selectborderwidth) developer
                                    }
                                    -selectforeground {
                                        set value [::ms::Check_Color $value invalid]
                                        switch -- $value {
                                            invalid { continue }
                                        }

                                        set ::ms::current($w,selectforeground)    $value
                                        set ::ms::managed_by($w,selectforeground) developer
                                    }
                                    -selectmode {
                                        set value [string tolower $value]
                                        switch -- $value {
                                            multiple -
                                            single   { set ::ms::current($w,selectmode) $value }
                                        }
                                    }
                                    -shellbackground {
                                        set value [::ms::Check_Color $value invalid]
                                        switch -- $value {
                                            invalid { continue }
                                        }

                                        set ::ms::current($w,shellbackground)    $value
                                        set ::ms::managed_by($w,shellbackground) developer
                                    }
                                    -state {
                                        set value [string tolower $value]
                                        switch -- $value {
                                            disabled {
                                                set ::ms::current($w,state) disabled

                                                # Set the widget's dynamic state to 'disabled'
                                                set ::ms::data($w,statespec) [lreplace $::ms::data($w,statespec) 3 3 "disabled"]
                                            }
                                            normal {
                                                set ::ms::current($w,state) normal

                                                # Set the widget's dynamic state to '!disabled'
                                                set ::ms::data($w,statespec) [lreplace $::ms::data($w,statespec) 3 3 "!disabled"]
                                            }
                                        }
                                    }
                                    -style {
                                        if { $value in $::ms::style($::ms::theme) } {
                                            # Remove the widget's real address from the style list that contains all the listbox classtype real addresses
                                            # with style '::ms::current($w,style)'.
                                            set index [lsearch -exact $::ms::style($::ms::current($w,style),listbox,addrs) $w]
                                            switch -- $index {
                                                -1      {}
                                                default { set ::ms::style($::ms::current($w,style),listbox,addrs) [lremove $::ms::style($::ms::current($w,style),listbox,addrs) $index] }
                                            }

                                            # Add the widget's real address to the address list that contains all the widgets addresses with style 'value'.
                                            lappend ::ms::style($value,listbox,addrs) $w

                                            # If needed, remove the '::ms::current($w,style)' from the style list that contains all the available styles
                                            # for the listbox classtype.
                                            switch -- [llength $::ms::style($::ms::current($w,style),listbox,addrs)] {
                                                0   {
                                                    set index [lsearch -exact $::ms::style(listbox,classtype) $::ms::current($w,style)]
                                                    switch -- $index {
                                                        -1      {}
                                                        default { set ::ms::style(listbox,classtype) [lremove $::ms::style(listbox,classtype) $index] }
                                                    }
                                                }
                                            }

                                            # If needed, add 'value' to the available styles for the listbox classtype.
                                            if { $value ni $::ms::style(listbox,classtype) } {
                                                lappend ::ms::style(listbox,classtype) $value
                                            }

                                            # Update the current style associated with the widget with 'value'.
                                            set ::ms::current($w,style) $value
                                        }
                                    }
                                    -takefocus {
                                        switch -nocase -- $value {
                                            0        -
                                            no       -
                                            off      -
                                            false    -
                                            disabled { set ::ms::current($w,takefocus) 0 }
                                            1        -
                                            yes      -
                                            on       -
                                            true     -
                                            enabled  { set ::ms::current($w,takefocus) 1 }
                                        }
                                    }
                                    -values { set ::ms::current($w,values) $value }
                                    -xscrollcommand {
                                        switch -- $::ms::current($w,scrollable) {
                                            true { continue }
                                        }

                                        switch -- [llength $value] {
                                            0   { set ::ms::current($w,xscrollcommand) "" }
                                            2   { set ::ms::current($w,xscrollcommand) $value  }
                                        }
                                    }
                                    -yscrollcommand {
                                        switch -- $::ms::current($w,scrollable) {
                                            true { continue }
                                        }

                                        switch -- [llength $value] {
                                            0   { set ::ms::current($w,yscrollcommand) "" }
                                            2   { set ::ms::current($w,yscrollcommand) $value  }
                                        }
                                    }
                                }
                            }

                            # Set the default value for each styleable option and if the option is managed by Tk, set also its current value.
                            foreach option $::ms::listbox(styleable,options) {
                                set ::ms::default($w,$option) $::ms::styleopt($::ms::theme,Listbox,$option)

                                switch -- $::ms::managed_by($w,$option) {
                                    Tk  {
                                        switch -- [info exists ::ms::styleopt($::ms::theme,$::ms::current($w,style),$option)] {
                                            0   { set ::ms::current($w,$option) $::ms::default($w,$option) }
                                            1   { set ::ms::current($w,$option) $::ms::styleopt($::ms::theme,$::ms::current($w,style),$option) }
                                        }
                                    }
                                }
                            }

                            # Check the widget's physical state and set the cursor, statespec and takefocus accordingly.
                            switch -- $::ms::current($w,state) {
                                disabled {
                                    set cursor    arrow
                                    set takefocus 0
                                }
                                normal {
                                    set cursor    $::ms::current($w,cursor)
                                    set takefocus $::ms::current($w,takefocus)
                                }
                            }

                            ##################################
                            ##                              ##
                            ##     CONFIGURE THE WIDGET     ##
                            ##                              ##
                            ##################################

                            # Note: 'borderwidth', 'columns', 'cursor', 'font', 'justify', 'relief' and 'rows'
                            #        are not allowed to change if the statespec changes.

                            # background
                            switch -- $::ms::managed_by($w,background) {
                                developer { set ::ms::data($w,background) $::ms::current($w,background) }
                                Tk        { set ::ms::data($w,background) [_ttk_style lookup $::ms::current($w,style) -background $::ms::data($w,statespec) $::ms::default($w,background)] }
                            }

                            # bordercolor
                            switch -- $::ms::managed_by($w,bordercolor) {
                                developer { set ::ms::data($w,bordercolor) $::ms::current($w,bordercolor) }
                                Tk        { set ::ms::data($w,bordercolor) [_ttk_style lookup $::ms::current($w,style) -bordercolor $::ms::data($w,statespec) $::ms::default($w,bordercolor)] }
                            }

                            # foreground
                            switch -- $::ms::managed_by($w,foreground) {
                                developer { set ::ms::data($w,foreground) $::ms::current($w,foreground) }
                                Tk        { set ::ms::data($w,foreground) [_ttk_style lookup $::ms::current($w,style) -foreground $::ms::data($w,statespec) $::ms::default($w,foreground)] }
                            }

                            # preselectbackground
                            switch -- $::ms::managed_by($w,preselectbackground) {
                                developer { set ::ms::data($w,preselectbackground) $::ms::current($w,preselectbackground) }
                                Tk        { set ::ms::data($w,preselectbackground) [_ttk_style lookup $::ms::current($w,style) -preselectbackground $::ms::data($w,statespec) $::ms::default($w,preselectbackground)] }
                            }

                            # preselectforeground
                            switch -- $::ms::managed_by($w,preselectforeground) {
                                developer { set ::ms::data($w,preselectforeground) $::ms::current($w,preselectforeground) }
                                Tk        { set ::ms::data($w,preselectforeground) [_ttk_style lookup $::ms::current($w,style) -preselectforeground $::ms::data($w,statespec) $::ms::default($w,preselectforeground)] }
                            }

                            # selectbackground
                            switch -- $::ms::managed_by($w,selectbackground) {
                                developer { set ::ms::data($w,selectbackground) $::ms::current($w,selectbackground) }
                                Tk        { set ::ms::data($w,selectbackground) [_ttk_style lookup $::ms::current($w,style) -selectbackground $::ms::data($w,statespec) $::ms::default($w,selectbackground)] }
                            }

                            # selectborderwidth
                            switch -- $::ms::managed_by($w,selectborderwidth) {
                                developer { set ::ms::data($w,selectborderwidth) $::ms::current($w,selectborderwidth) }
                                Tk        { set ::ms::data($w,selectborderwidth) [_ttk_style lookup $::ms::current($w,style) -selectborderwidth $::ms::data($w,statespec) $::ms::default($w,selectborderwidth)] }
                            }

                            # selectforeground
                            switch -- $::ms::managed_by($w,selectforeground) {
                                developer { set ::ms::data($w,selectforeground) $::ms::current($w,selectforeground) }
                                Tk        { set ::ms::data($w,selectforeground) [_ttk_style lookup $::ms::current($w,style) -selectforeground $::ms::data($w,statespec) $::ms::default($w,selectforeground)] }
                            }

                            # Set the listbox options.
                            set listbox_options [list        -activestyle $::ms::current($w,activestyle) \
                                                              -background $::ms::data($w,background) \
                                                                  -cursor $cursor \
                                                         -exportselection $::ms::current($w,exportselection) \
                                                      -disabledforeground $::ms::data($w,foreground) \
                                                                    -font $::ms::current($w,font) \
                                                              -foreground $::ms::data($w,foreground) \
                                                                  -height $::ms::temp($w,rows) \
                                                                 -justify $::ms::current($w,justify) \
                                                            -listvariable ::ms::current($w,values) \
                                                        -selectbackground $::ms::data($w,selectbackground) \
                                                       -selectborderwidth $::ms::data($w,selectborderwidth) \
                                                        -selectforeground $::ms::data($w,selectforeground) \
                                                              -selectmode $::ms::current($w,selectmode) \
                                                                   -state $::ms::current($w,state) \
                                                               -takefocus $takefocus \
                                                                   -width $::ms::temp($w,columns)];

                            # Note: The '-bordercolor' option is not understanded by Tk listboxes, but is made available trough
                            #       a carefull use of the '-borderwidth', '-highlightbackground', '-highlightcolor',
                            #       '-highlightthickness' and '-relief' options in a way that make the bordercolor option behave
                            #       like it behaves in other widgets that understands the bordercolor.

                            # Check the 'relief' type.
                            switch -- $::ms::current($w,relief) {
                                flat  -
                                solid {
                                    lappend listbox_options         -borderwidth 0 \
                                                            -highlightbackground $::ms::data($w,bordercolor) \
                                                                 -highlightcolor $::ms::data($w,bordercolor) \
                                                             -highlightthickness $::ms::current($w,borderwidth) \
                                                                         -relief flat;
                                }
                                default {
                                    lappend listbox_options         -borderwidth $::ms::current($w,borderwidth) \
                                                            -highlightbackground $::ms::data($w,background) \
                                                                 -highlightcolor $::ms::data($w,background) \
                                                             -highlightthickness 0 \
                                                                         -relief $::ms::current($w,relief);
                                }
                            }

                            # Check if the widget is scrollable or not.
                            switch -- $::ma::current($w,scrollable) {
                                false {
                                    ############################
                                    ##                        ##
                                    ##     SIMPLE LISTBOX     ##
                                    ##                        ##
                                    ############################

                                    #####################
                                    ##                 ##
                                    ##     LISTBOX     ##
                                    ##                 ##
                                    #####################

                                    # Note: Tk listboxes don't understands styles, at least not natively.
                                    #       No internal styles needs to be created.

                                    # Add the provided 'xscrollcommand' and 'yscrollcommand' data.
                                    lappend listbox_options -xscrollcommand $::ms::current($w,xscrollcommand) \
                                                            -yscrollcommand $::ms::current($w,yscrollcommand);

                                    # Configure the widget.
                                    interp invokehidden {} $w configure {*}$listbox_options
                                }
                                true {
                                    ################################
                                    ##                            ##
                                    ##     SCROLLABLE LISTBOX     ##
                                    ##                            ##
                                    ################################

                                    # Remove any provided or default 'xscrollcommand' or 'yscrollcommand' values and substitute them with the empty string.
                                    set ::ms::current($w,xscrollcommand) ""
                                    set ::ms::current($w,yscrollcommand) ""

                                    ##################
                                    ##              ##
                                    ##     HULL     ##
                                    ##              ##
                                    ##################

                                    # Set the hull object style name.
                                    set ::ms::style($w,hull) [string cat "_sb=" $::ms::current($w,shellbackground) \
                                                                         ".TFrame"];

                                    # If needed, create the hull object style name.
                                    if { $::ms::style($w,hull) ni $::ms::style($::ms::theme,created_by_mustang) } {
                                        _ttk_style configure $::ms::style($w,hull) -background $::ms::current($w,shellbackground)

                                        # Add the hull object style name to the theme styles list created by mustang.
                                        lappend ::ms::style($::ms::theme,created_by_mustang) $::ms::style($w,hull)
                                    }

                                    # Initialize the hull object mapping.
                                    set mapping [list ]

                                    # shellbackground
                                    switch -- $::ms::managed_by($w,shellbackground) {
                                        developer { lappend mapping -background [list pressed $::ms::current($w,shellbackground)] }
                                        Tk  {
                                            # Check if a 'shellbackground' mapping exists for '::ms::current($w,style)'.
                                            switch -- [info exists ::ms::stylemap($::ms::theme,$::ms::current($w,style),shellbackground)] {
                                                1   { lappend mapping -background $::ms::stylemap($::ms::theme,$::ms::current($w,style),shellbackground) }
                                            }
                                        }
                                    }

                                    # If needed, create the hull object mapping.
                                    if { $mapping ni $::ms::stylemap($::ms::theme,created_by_mustang) } {
                                        _ttk_style map $::ms::style($w,hull) {*}$mapping

                                        # Add the hull object mapping to the stylemap list containing all the mappings
                                        # created by mustang for the current theme.
                                        lappend ::ms::stylemap($::ms::theme,created_by_mustang) $mapping
                                    }

                                    # Apply the changes.
                                    interp invokehidden {} $w configure -style $::ms::style($w,hull)

                                    #####################
                                    ##                 ##
                                    ##     LISTBOX     ##
                                    ##                 ##
                                    #####################

                                    # Note: Tk listboxes don't understands styles, at least not natively.
                                    #       No internal styles needs to be created.

                                    # Apply the changes.
                                    $w.listbox configure {*}$listbox_options

                                    ########################
                                    ##                    ##
                                    ##     SCROLLBARS     ##
                                    ##                    ##
                                    ########################

                                    # Configure the fake scrollbars.
                                    $w.fake_x configure -style $::ms::style($w,hull)
                                    $w.fake_y configure -style $::ms::style($w,hull)

                                    # Update the scrollbars.
                                    ::ms::listbox::Scrollbar_Update $w
                                }
                            }

                            ##############################################
                            ##                                          ##
                            ##     RECOLOR THE INDEXES IF NECESSARY     ##
                            ##                                          ##
                            ##############################################

                            # Check if the listbox have any items.
                            switch -- [llength $::ms::current($w,values)] {
                                0   {
                                    set ::ms::data($w,selected_indexes)  [list ]
                                    set ::ms::data($w,preselected_index) ""
                                }
                                default {
                                    # Check if the widget is scrollable or not.
                                    switch -- $::ms::current($w,scrollable) {
                                        false { set address [list interp invokehidden {} $w] }
                                        true  { set address [list $w.listbox] }
                                    }

                                    # Check if there are no selected indexes (in case new listbox values were provided).
                                    switch -- [llength $::ms::data($w,selected_indexes)] {
                                        0   {
                                            # Deselect any listbox index by coloring them with the 'not selected' colors.
                                            set index 0
                                            while { $index < [interp invokehidden {} $w size] } {
                                                {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                                                 -foreground $::ms::data($w,foreground);

                                                incr index
                                            }

                                            # Select the 'first' index by coloring it with the 'selected' colors.
                                            {*}$address itemconfigure 0 -background $::ms::data($w,selectbackground) \
                                                                        -foreground $::ms::data($w,selectforeground);

                                            # Update the selected indexes list.
                                            set ::ms::data($w,selected_indexes) [list 0]

                                            # Set the 'preselected' index.
                                            set ::ms::data($w,preselected,index) 0

                                            # Set the new 'anchor' index.
                                            {*}$address selection anchor 0

                                            ## Set the active style.
                                            #{*}$address configure -activestyle $::ms::current($w,activestyle)

                                            # Activate the 'preselected' index.
                                            {*}$address activate 0

                                            # Adjust the listbox viewport so that the 'preselected' index will be viewable.
                                            {*}$address see 0
                                        }
                                    }
                                }
                            }

                            return ""
                        }
                        default { ::ms::Error "Invalid number of arguments." $caller_info }
                    }
                }
            }
        }
        curselection {
            # Synopsis:
            #
            # *window* **curselection**
            switch -- [llength $args] {
                0   {
                    # Execute the command.
                    return $::ms::data($w,selected_indexes)
                }
                default { ::ms::Error "Invalid number of arguments." $caller_info }
            }
        }
        delete {
            # Synopsis:
            #
            # *window* **delete** *index*
            # *window* **delete** *first* *last*
            switch -- [llength $args] {
                1   {
                    set index $args

                    # Check the widget's physical state.
                    switch -- $::ms::current($w,state) {
                        disabled { return "" }
                    }

                    # Check if there are items associated to the listbox.
                    switch -- [llength $::ms::current($w,values)] {
                        0   { return "" }
                    }

                    # Get the listbox size.
                    set size [{*}$address size]

                    # Check if 'index' is the special word 'end'.
                    switch -nocase -- $index {
                        end     { set index [expr { $size-1 }] }
                        default {
                            # Check that 'index' is a positive integer value.
                            switch -- [string is integer -strict $index] {
                                0   {
                                    try {
                                        {*}$address index $index
                                    } on error {} {
                                        ::ms::Error "Invalid index, '$index'." $caller_info
                                    } on ok { result } {
                                        set index $result
                                    }
                                }
                                1   {
                                    if { $index < 0 } {
                                        set index 0
                                    } elseif { $index >= $size } {
                                        set index [expr { $size-1 }]
                                    }
                                }
                            }
                        }
                    }

                    # Remove the 'index' index element from the listbox variable.
                    set ::ms::current($w,values) [lremove $::ms::current($w,values) $index]

                    # Update the listbox with the new values.
                    {*}$address configure -listvariable ::ms::current($w,values)

                    # Set the shifting amount.
                    set amount -1

                    # Check the 'selectmode'.
                    switch -- $::ms::current($w,selectmode) {
                        single {
                            # Get the currently selected index.
                            set currently_selected_index [lindex $::ms::data($w,selected_indexes) 0]

                            # Check it against the index that needs to be removed.
                            if { $currently_selected_index == $index } {
                                # Select the first index.
                                # Note: Remember one index must always be selected.
                                set ::ms::data($w,selected_indexes) [list 0]
                            } elseif { $currently_selected_index > $index } {
                                # Shift the currently selected index by 'amount'.
                                set ::ms::data($w,selected_indexes) [list [expr { $currently_selected_index+$amount }]]
                            }
                        }
                        multiple {
                            # Initialize the new selected indexes list.
                            set new_selected_indexes [list ]

                            # Check each currently selected index against the index that needs to be removed.
                            foreach currently_selected_index $::ms::data($w,selected_indexes) {
                                if { $currently_selected_index < $index } {
                                    # Keep the currently selected index.
                                    lappend new_selected_indexes $currently_selected_index
                                } elseif { $currently_selected_index > $index } {
                                    # Shift the currently selected index by 'amount'.
                                    lappend new_selected_indexes [expr { $currently_selected_index+$amount }]
                                }
                            }

                            # Check if the new selected indexes list is empty.
                            # Note: Remember one index must always be selected.
                            switch -- [llength $new_selected_indexes] {
                                0   {
                                    # Select the first index.
                                    # Note: Remember one index must always be selected.
                                    set new_selected_indexes [list 0]
                                }
                            }

                            # Update the selected indexes list.
                            set ::ms::data($w,selected_indexes) $new_selected_indexes
                        }
                    }

                    # Update the preselected index.
                    if { $::ms::data($w,preselected_index) == $index } {
                        # Move the preselected index to the new last selected index.
                        set ::ms::data($w,preselected_index) [lindex $::ms::data($w,selected_indexes) end]
                    } elseif { $::ms::data($w,preselected_index) > $index } {
                        # Shift the preselected index by 'amount'.
                        set ::ms::data($w,preselected_index) [expr { $::ms::data($w,preselected_index)+$amount }]
                    }

                    # Recolor each listbox index with the appropriate colors.
                    set index 0
                    while { $index < $size } {
                        if { $index in $::ms::data($w,selected_indexes) } {
                            {*}$address itemconfigure $index -background $::ms::data($w,selectbackground) \
                                                             -foreground $::ms::data($w,selectforeground);
                        } elseif { $index == $::ms::data($w,preselected_index) } {
                            {*}$address itemconfigure $index -background $::ms::data($w,preselectbackground) \
                                                             -foreground $::ms::data($w,preselectforeground);
                        } else {
                            {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                             -foreground $::ms::data($w,foreground);
                        }

                        incr index
                    }

                    # Set the new 'anchor' index.
                    {*}$address selection anchor $last_selected

                    # Set the active style.
                    {*}$address configure -activestyle $::ms::current($w,activestyle)

                    # Activate the 'last_selected'.
                    {*}$address activate $last_selected

                    # Adjust the listbox viewport so that the 'last_selected' index will be viewable.
                    {*}$address see $last_selected

                    return ""
                }
                2   {
                    set first [lindex $args 0]
                    set last  [lindex $args 1]

                    # Check the widget's physical state.
                    switch -- $::ms::current($w,state) {
                        disabled { return "" }
                    }

                    # Check if there are items associated to the listbox.
                    switch -- [llength $::ms::current($w,values)] {
                        0   { return "" }
                    }

                    # Get the listbox size.
                    set size [{*}$address size]

                    # Check if 'first' is the special word 'end'.
                    switch -nocase -- $first {
                        end     { set first [expr { $size-1 }] }
                        default {
                            # Check that 'first' is a positive integer value.
                            switch -- [string is integer -strict $first] {
                                0   {
                                    try {
                                        {*}$address index $first
                                    } on error {} {
                                        ::ms::Error "Invalid index, '$first'." $caller_info
                                    } on ok { result } {
                                        set index $result
                                    }
                                }
                                1   {
                                    if { $first < 0 } {
                                        set first 0
                                    } elseif { $first >= $size } {
                                        set first [expr { $size-1 }]
                                    }
                                }
                            }
                        }
                    }

                    # Check if 'last' is the special word 'end'.
                    switch -nocase -- $last {
                        end     { set last [expr { $size-1 }] }
                        default {
                            # Check that 'last' is a positive integer value.
                            switch -- [string is integer -strict $last] {
                                0   {
                                    try {
                                        {*}$address index $last
                                    } on error {} {
                                        ::ms::Error "Invalid index, '$last'." $caller_info
                                    } on ok { result } {
                                        set index $result
                                    }
                                }
                                1   {
                                    if { $last < 0 } {
                                        set last 0
                                    } elseif { $last >= $size } {
                                        set last [expr { $size-1 }]
                                    }
                                }
                            }
                        }
                    }

                    # Make sure that 'first' is lesser than 'last'.
                    if { $first > $last } {
                        set param $first

                        set first $last
                        set last  $param
                    }

                    # Compute the shifting amount that needs to be applied.
                    set amount [expr { $first-$last }]

                    # Remove the elements included between 'first' and 'last' (inclusive) from the listbox variable.
                    set ::ms::current($w,values) [lremove $::ms::current($w,values) $first $last]

                    # Update the listbox with the new values.
                    {*}$address configure -listvariable ::ms::current($w,values)

                    # Check the 'selectmode'.
                    switch -- $::ms::current($w,selectmode) {
                        single {
                            # Get the currently selected index.
                            set currently_selected_index [lindex $::ms::data($w,selected_indexes) 0]

                            # Check it against the indexes that needs to be removed.
                            if { ($currently_selected_index >= $first) && ($currently_selected_index <= $last) } {
                                # Select the first index.
                                # Note: Remember one index must always be selected.
                                set ::ms::data($w,selected_indexes) [list 0]
                            } elseif { $currently_selected_index > $last } {
                                # Shift the currently selected index by 'amount'.
                                set ::ms::data($w,selected_indexes) [list [expr { $currently_selected_index+$amount }]]
                            }
                        }
                        multiple {
                            # Initialize the new selected indexes list.
                            set new_selected_indexes [list ]

                            # Check each currently selected index against the index that needs to be removed.
                            foreach currently_selected_index $::ms::data($w,selected_indexes) {
                                if { $currently_selected_index < $first } {
                                    # Keep the currently selected index.
                                    lappend new_selected_indexes $currently_selected_index
                                } elseif { $currently_selected_index > $last } {
                                    # Shift the currently selected index by 'amount'.
                                    lappend new_selected_indexes [expr { $currently_selected_index+$amount }]
                                }
                            }

                            # Check if the new selected indexes list is empty.
                            # Note: Remember one index must always be selected.
                            switch -- [llength $new_selected_indexes] {
                                0   {
                                    # Select the first index.
                                    # Note: Remember one index must always be selected.
                                    set new_selected_indexes [list 0]
                                }
                            }

                            # Update the selected indexes list.
                            set ::ms::data($w,selected_indexes) $new_selected_indexes
                        }
                    }

                    # Update the preselected index.
                    if { $::ms::data($w,preselected_index) == $first } {
                        # Move the preselected index to the new last selected index.
                        set ::ms::data($w,preselected_index) [lindex $::ms::data($w,selected_indexes) end]
                    } elseif { $::ms::data($w,preselected_index) > $last } {
                        # Shift the preselected index by 'amount'.
                        set ::ms::data($w,preselected_index) [expr { $::ms::data($w,preselected_index)+$amount }]
                    }

                    # Recolor each listbox index with the appropriate colors.
                    set index 0
                    while { $index < $size } {
                        if { $index in $::ms::data($w,selected_indexes) } {
                            {*}$address itemconfigure $index -background $::ms::data($w,selectbackground) \
                                                             -foreground $::ms::data($w,selectforeground);
                        } elseif { $index == $::ms::data($w,preselected_index) } {
                            {*}$address itemconfigure $index -background $::ms::data($w,preselectbackground) \
                                                             -foreground $::ms::data($w,preselectforeground);
                        } else {
                            {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                             -foreground $::ms::data($w,foreground);
                        }

                        incr index
                    }

                    # Set the new 'anchor' index.
                    {*}$address selection anchor $last_selected

                    # Set the active style.
                    {*}$address configure -activestyle $::ms::current($w,activestyle)

                    # Activate the 'last_selected'.
                    {*}$address activate $last_selected

                    # Adjust the listbox viewport so that the 'last_selected' index will be viewable.
                    {*}$address see $last_selected

                    return ""
                }
                default { ::ms::Error "Invalid number of arguments." $caller_info }
            }
        }
        get {
            # Synopsis:
            #
            # *window* **get** *first* *last*
            # *window* **get** *index*
            switch -- [llength $args] {
                1   -
                2   {
                    # Execute the command.
                    try {
                        {*}$address get {*}$args
                    } on error { errortext errorcode } {
                        ::ms::Error "$errortext" $caller_info
                    } on ok { result } {
                        return $result
                    }
                }
                default { ::ms::Error "Invalid number of arguments." $caller_info }
            }
        }
        identify {
            # Synopsis:
            #
            # *window* **identify** *x* *y*
            # *window* **identify** **element** *x* *y*
            switch -- [llength $args] {
                2   {
                    # Synopsis:
                    #
                    # *window* **identify** *x* *y*
                    set x [lindex $args 0]
                    set y [lindex $args 1]
                }
                3   {
                    # Synopsis:
                    #
                    # *window* **identify** *x* *y*
                    # *window* **identify** **element** *x* *y*
                    set option [lindex $args 0]
                    set x      [lindex $args 1]
                    set y      [lindex $args 2]

                    # Check the 'option' provided.
                    switch -- $option {
                        element {}
                        default { ::ms::Error "Invalid option, '$args'." $caller_info }
                    }
                }
                default { ::ms::Error "Invalid number of arguments." $caller_info }
            }

            # Check that the (x,y) relative coordinates provided are valid.
            switch -- [string is integer -strict $x] {
                0   { return "" }
                1   {
                    # Check that the 'x' coordinate is a positive integer ('0' included).
                    if { $x < 0 } {
                        return ""
                    }
                }
            }

            switch -- [string is integer -strict $y] {
                0   { return "" }
                1   {
                    # Check that the 'y' coordinate is a positive integer ('0' included).
                    if { $y < 0 } {
                        return ""
                    }
                }
            }

            update idletasks

            # Get the height and width of the container ('$w').
            set height [_winfo height $w]
            set width  [_winfo width  $w]

            # Get the root coordinates of the north-west corner of the container ('$w').
            set X1 [_winfo rootx $w]
            set Y1 [_winfo rooty $w]

            # Compute the root coordinate of the south-east corner of the container ('$w').
            set X2 [expr { $X1+$width}]
            set Y2 [expr { $Y1+$height}]

            # Transform the relative coordinates provided into root coordinates.
            set X [expr { $X1+$x }]
            set Y [expr { $Y1+$y }]

            # Check if the root coordinates (X,Y) are outside the (X1,Y1)-(X2,Y2) root coordinates.
            if { ($X < $X1) || ($X > $X2) || ($Y < $Y1) || ($Y > $Y2) } {
                return ""
            }

            # Check if the widget is scrollable or not.
            switch -- $::ms::current($w,scrollable) {
                false { return "Listbox.area" }
                true  {
                    # Get the widget's real address containing the point given by the root coordinates calculated.
                    set widget [_winfo containing -display $w $X $Y]

                    # Execute the command.
                    if { $widget eq $w } {
                        return "Listbox.hull"
                    } elseif { $widget eq "$w.x" } {
                        return "Listbox.x"
                    } elseif { $widget eq "$w.y" } {
                        return "Listbox.y"
                    } else {
                        return "Listbox.area"
                    }
                }
            }
        }
        index {
            # Synopsis:
            #
            # *window* **index** *index*
            switch -- [llength $args] {
                1   {
                    set index $args

                    # Check if there are items associated to the listbox.
                    switch -- [llength $::ms::current($w,values)] {
                        0   { return "" }
                    }

                    # Get the listbox size.
                    set size [{*}$address size]

                    # Check if 'index' is the special word 'end'.
                    switch -nocase -- $index {
                        end     { return [expr { $size-1 }] }
                        default {
                            # Check that 'index' is a positive integer value.
                            switch -- [string is integer -strict $index] {
                                0   {
                                    try {
                                        {*}$address index $index
                                    } on error {} {
                                        ::ms::Error "Invalid index, '$index'." $caller_info
                                    } on ok { result } {
                                        return $result
                                    }
                                }
                                1   {
                                    if { $index < 0 } {
                                        set index 0
                                    } elseif { $index >= $size } {
                                        set index [expr { $size-1 }]
                                    } else {
                                        return $index
                                    }
                                }
                            }
                        }
                    }
                }
                default { ::ms::Error "Invalid number of arguments." $caller_info }
            }
        }
        insert {
            # Synopsis:
            #
            # *window* **insert** *index* *element* ?*element*? ... ?*element*?

            switch -- [llength $args] {
                0   -
                1   { ::ms::Error "Invalid number of arguments." $caller_info }
            }

            set index [lindex  $args 0]
            set args  [lremove $args 0]

            # Check the widget's physical state.
            switch -- $::ms::current($w,state) {
                disabled { return "" }
            }

            # Check if there are items associated to the listbox.
            switch -- [llength $::ms::current($w,values)] {
                0   { return "" }
            }

            # Get the listbox size.
            set size [{*}$address size]

            # Check if 'index' is the special word 'end'.
            switch -nocase -- $index {
                end     { set index [expr { $size-1 }] }
                default {
                    # Check that 'index' is a positive integer value.
                    switch -- [string is integer -strict $index] {
                        0   {
                            try {
                                {*}$address index $index
                            } on error {} {
                                ::ms::Error "Invalid index, '$index'." $caller_info
                            } on ok { result } {
                                set index $result
                            }
                        }
                        1   {
                            if { $index < 0 } {
                                set index 0
                            } elseif { $index >= $size } {
                                set index [expr { $size-1 }]
                            }
                        }
                    }
                }
            }

            # Compute the shifting amount that needs to be applied.
            set amount [expr { [llength $args]-1 }]

            # Add the new elements to the listbox variable at the 'index' position.
            set ::ms::current($w,values) [linsert $::ms::current($w,values) $index {*}$args]

            # Update the listbox with the new values.
            {*}$address configure -listvariable ::ms::current($w,values)

            # Check the 'selectmode'.
            switch -- $::ms::current($w,selectmode) {
                single {
                    # Get the currently selected index.
                    set currently_selected_index [lindex $::ms::data($w,selected_indexes) 0]

                    # Check the currently selected index against the index provided.
                    if { $currently_selected_index >= $index } {
                        # Shift the currently selected index by 'amount'.
                        set ::ms::data($w,selected_indexes) [expr { $currently_selected_index+$amount }]
                    }
                }
                multiple {
                    # Initialize the new selected indexes list.
                    set new_selected_indexes [list ]

                    # Check each currently selected index against the index provided.
                    foreach currently_selected_index $::ms::data($w,selected_indexes) {
                        if { $currently_selected_index < $index } {
                            # Keep the currently selected index.
                            lappend new_selected_indexes $currently_selected_index
                        } else {
                            # Shift the currently selected index by 'amount'.
                            lappend new_selected_indexes [expr { $currently_selected_index+$amount }]
                        }
                    }

                    # Update the selected indexes list.
                    set ::ms::data($w,selected_indexes) $selected_indexes
                }
            }

            # Update the preselected index.
            if { $::ms::data($w,preselected_index) == $first } {
                # Move the preselected index to the new last selected index.
                set ::ms::data($w,preselected_index) [lindex $::ms::data($w,selected_indexes) end]
            } elseif { $::ms::data($w,preselected_index) > $last } {
                # Shift the preselected index by 'amount'.
                set ::ms::data($w,preselected_index) [expr { $::ms::data($w,preselected_index)+$amount }]
            }

            # Recolor each listbox index with the appropriate colors.
            set index 0
            while { $index < $size } {
                if { $index in $::ms::data($w,selected_indexes) } {
                    {*}$address itemconfigure $index -background $::ms::data($w,selectbackground) \
                                                     -foreground $::ms::data($w,selectforeground);
                } elseif { $index == $::ms::data($w,preselected_index) } {
                    {*}$address itemconfigure $index -background $::ms::data($w,preselectbackground) \
                                                     -foreground $::ms::data($w,preselectforeground);
                } else {
                    {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                     -foreground $::ms::data($w,foreground);
                }

                incr index
            }

            # Set the new 'anchor' index.
            {*}$address selection anchor $last_selected

            # Set the active style.
            {*}$address configure -activestyle $::ms::current($w,activestyle)

            # Activate the 'last_selected'.
            {*}$address activate $last_selected

            # Adjust the listbox viewport so that the 'last_selected' index will be viewable.
            {*}$address see $last_selected

            return ""
        }
        instate {
            # Synopsis:
            #
            # *window* **instate** *statespec*
            # *window* **instate** *statespec* *script*
            switch -- [llength $args] {
                1   {
                    # Synopsis:
                    #
                    # *window* **instate** *statespec*
                    set statespec [lindex $args 0]

                    # Check the 'statespec' provided.
                    switch -- $statespec {
                        ""      -
                        normal  { set statespec $::ms::data(statespec,normal) }
                        default {
                            foreach state $statespec {
                                switch -- [::ms::Check_State $state] {
                                    invalid { ::ms::Error "Invalid statespec, '$state'." $caller_info }
                                }
                            }
                        }
                    }

                    # Compare the statespec provided with the current statespec of the widget.
                    set boolean 1
                    foreach state $statespec {
                        if { $state ni $::ms::data($w,statespec) } {
                            set boolean 0
                            break
                        }
                    }

                    return $boolean
                }
                2   {
                    # Synopsis:
                    #
                    # *window* **instate** *statespec* *script*
                    set statespec [lindex $args 0]
                    set script    [lindex $args 1]

                    # Check the 'statespec' provided.
                    switch -- $statespec {
                        ""      -
                        normal  { set statespec $::ms::data(statespec,normal) }
                        default {
                            foreach state $statespec {
                                switch -- [::ms::Check_State $state] {
                                    invalid { ::ms::Error "Invalid statespec, '$state'." $caller_info }
                                }
                            }
                        }
                    }

                    # Compare the statespec provided with the current statespec of the widget.
                    foreach state $statespec {
                        if { $state ni $::ms::data($w,statespec) } {
                            return ""
                        }
                    }

                    # Execute the script.
                    try {
                        eval {*}$script
                    } on error { errortext errorcode } {
                        ::ms::Error "$errortext" $caller_info
                    } on ok { result } {
                        return $result
                    }
                }
                default { ::ms::Error "Invalid number of arguments." $caller_info }
            }
        }
        nearest {
            # Synopsis:
            #
            # *window* **nearest** *y*
            switch -- [llength $args] {
                1   {
                    # Execute the command.
                    try {
                        {*}$address nearest $args
                    } on error { errortext errorcode } {
                        ::ms::Error "Invalid value, '$args'" $caller_info
                    } on ok { result } {
                        return $result
                    }
                }
                default { ::ms::Error "Invalid number of arguments." $caller_info }
            }
        }
        scan {
            # Synopsis:
            #
            # *window* **scan** **mark**   *x* *y*
            # *window* **scan** **dragto** *x* *y*
            switch -- [llength $args] {
                3   {
                    set option [lindex $args 0]
                    set x      [lindex $args 1]
                    set y      [lindex $args 2]

                    # Check the widget's physical state.
                    switch -- $::ms::current($w,state) {
                        disabled { return "" }
                    }

                    # Check if there are items associated to the listbox.
                    switch -- [llength $::ms::current($w,values)] {
                        0   { return "" }
                    }

                    # Check the 'option' provided.
                    switch -- $option {
                        mark    -
                        dragto  {}
                        default { ::ms::Error "Invalid option, '$option'." $caller_info }
                    }

                    # Execute the command.
                    try {
                        {*}$address scan $option $x $y
                    } on error { errortext errorcode } {
                        ::ms::Error "$errortext" $caller_info
                    } on ok {} {
                        return ""
                    }
                }
                default { ::ms::Error "Invalid number of arguments." $caller_info }
            }
        }
        see {
            # Synopsis:
            #
            # *window* **see** *index*
            switch -- [llength $args] {
                1   {
                    set index $args

                    # Check the widget's physical state.
                    switch -- $::ms::current($w,state) {
                        disabled { return "" }
                    }

                    # Check if there are items associated to the listbox.
                    switch -- [llength $::ms::current($w,values)] {
                        0   { return "" }
                    }

                    # Get the listbox size.
                    set size [{*}$address size]

                    # Check if 'index' is the special word 'end'.
                    switch -nocase -- $index {
                        end     { set index [expr { $size-1 }] }
                        default {
                            # Check that 'index' is a positive integer value.
                            switch -- [string is integer -strict $index] {
                                0   {
                                    try {
                                        {*}$address index $index
                                    } on error {} {
                                        ::ms::Error "Invalid index, '$index'." $caller_info
                                    } on ok { result } {
                                        set index $result
                                    }
                                }
                                1   {
                                    if { $index < 0 } {
                                        set index 0
                                    } elseif { $index >= $size } {
                                        set index [expr { $size-1 }]
                                    }
                                }
                            }
                        }
                    }

                    # Execute the command.
                    {*}$address see $index

                    return ""
                }
                default { ::ms::Error "Invalid number of arguments." $caller_info }
            }
        }
        selection {
            # Synopsis:
            #
            # *window* **selection** **clear**    *first* *last*
            # *window* **selection** **clear**    *indexList*
            # *window* **selection** **includes** *index*
            # *window* **selection** **set**      *first* *last*
            # *window* **selection** **set**      *indexList*
            switch -- [llength $args] {
                2   {
                    # Synopsis:
                    #
                    # *window* **selection** **clear**    *indexList*
                    # *window* **selection** **includes** *index*
                    # *window* **selection** **set**      *indexList*
                    set option [lindex $args 0]

                    # Check the widget's physical state.
                    switch -- $::ms::current($w,state) {
                        disabled { return "" }
                    }

                    # Check if there are items associated to the listbox.
                    switch -- [llength $::ms::current($w,values)] {
                        0   { return "" }
                    }

                    # Get the listbox size.
                    set size [{*}$address size]

                    # Check the 'option' provided.
                    switch -- $option {
                        clear {
                            # Synopsis:
                            #
                            # *window* **selection** **clear** *indexList*
                            set indexList [lindex $args 1]

                            # Check every index of 'indexList'.
                            set checked_indexList [list ]
                            foreach index $indexList {
                                switch -nocase -- $index {
                                    end     { set index [expr { $size-1 }] }
                                    default {
                                        # Check that 'index' is a positive integer value.
                                        switch -- [string is integer -strict $index] {
                                            0   {
                                                try {
                                                    {*}$address index $index
                                                } on error {} {
                                                    ::ms::Error "Invalid index, '$index'." $caller_info
                                                } on ok { result } {
                                                    set index $result
                                                }
                                            }
                                            1   {
                                                if { $index < 0 } {
                                                    set index 0
                                                } elseif { $index >= $size } {
                                                    set index [expr { $size-1 }]
                                                }
                                            }
                                        }
                                    }
                                }

                                lappend checked_indexList $index
                            }

                            # If the 'preselected' index is not selected, color it with the 'not selected' colors.
                            if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
                                # Deselect the 'preselected' index by coloring it with the 'not selected' colors.
                                {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,background) \
                                                                                            -foreground $::ms::data($w,foreground);
                            }

                            # Execute the command.
                            switch -- $::ms::current($w,selectmode) {
                                single   {}
                                multiple {
                                    # Iterate every index in the checked index list.
                                    foreach index $checked_indexList {
                                        # Check if 'index' is already selected.
                                        set i [lsearch -exact $::ms::data($w,selected_indexes) $index]
                                        switch -- $i {
                                            -1      { continue }
                                            default {
                                                # Check if 'index' is the only index selected.
                                                switch -- [llength $::ms::data($w,selected_indexes)] {
                                                    1       { break }
                                                    default {
                                                        # Deselect 'index' by coloring it with the 'not selected' colors.
                                                        {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                                                         -foreground $::ms::data($w,foreground);

                                                        # Update the selected indexes list.
                                                        set ::ms::data($w,selected_indexes) [lremove $::ms::data($w,selected_indexes) $i]
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }

                            return ""
                        }
                        includes {
                            # Synopsis:
                            #
                            # *window* **selection** **includes** *index*
                            set index [lindex $args 1]

                            # Check if 'index' is the special word 'end'.
                            switch -nocase -- $index {
                                end     { set index [expr { $size-1 }] }
                                default {
                                    # Check that 'index' is a positive integer value.
                                    switch -- [string is integer -strict $index] {
                                        0   {
                                            try {
                                                {*}$address index $index
                                            } on error {} {
                                                ::ms::Error "Invalid index, '$index'." $caller_info
                                            } on ok { result } {
                                                set index $result
                                            }
                                        }
                                        1   {
                                            if { $index < 0 } {
                                                set index 0
                                            } elseif { $index >= $size } {
                                                set index [expr { $size-1 }]
                                            }
                                        }
                                    }
                                }
                            }

                            # Execute the command.
                            if { $index in $::ms::data($w,selected_indexes) } {
                                return 1
                            } else {
                                return 0
                            }
                        }
                        set {
                            # Synopsis:
                            #
                            # *window* **selection** **set** *indexList*
                            set indexList [lindex $args 1]

                            # Check every index of 'indexList'.
                            set checked_indexList [list ]
                            foreach index $indexList {
                                switch -nocase -- $index {
                                    end     { set index [expr { $size-1 }] }
                                    default {
                                        # Check that 'index' is a positive integer value.
                                        switch -- [string is integer -strict $index] {
                                            0   {
                                                try {
                                                    {*}$address index $index
                                                } on error {} {
                                                    ::ms::Error "Invalid index, '$index'." $caller_info
                                                } on ok { result } {
                                                    set index $result
                                                }
                                            }
                                            1   {
                                                if { $index < 0 } {
                                                    set index 0
                                                } elseif { $index >= $size } {
                                                    set index [expr { $size-1 }]
                                                }
                                            }
                                        }
                                    }
                                }

                                lappend checked_indexList $index
                            }

                            # If the 'preselected' index is not selected, color it with the 'not selected' colors.
                            if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
                                # Deselect the 'preselected' index by coloring it with the 'not selected' colors.
                                {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,background) \
                                                                                            -foreground $::ms::data($w,foreground);
                            }

                            # Get the last index to select from the checked index list.
                            set last_checked [lindex $checked_indexList end]

                            # Execute the command.
                            switch -- $::ms::current($w,selectmode) {
                                single {
                                    # Note: The 'single' select mode doesn't allow more than one index selected at the time.
                                    #       We will select only the 'last_checked' index and deselect everything else.

                                    # Check if the 'last_checked' index is already selected or not.
                                    if { $last_checked ni $::ms::data($w,selected_indexes) } {
                                        # Get the current selected index.
                                        set current [lindex $::ms::data($w,selected_indexes) 0]

                                        # Deselect the 'current' index by coloring it with the 'not selected' colors.
                                        {*}$address itemconfigure $current -background $::ms::data($w,background) \
                                                                           -foreground $::ms::data($w,foreground);

                                        # Select the 'last_checked' index by coloring it with the 'selected' colors.
                                        {*}$address itemconfigure $last_checked -background $::ms::data($w,selectbackground) \
                                                                                -foreground $::ms::data($w,selectforeground);

                                        # Update the selected indexes list.
                                        set ::ms::data($w,selected_indexes) [list $last_checked]
                                    }
                                }
                                multiple {
                                    # Deselect every listbox index by coloring them with the 'not selected' colors.
                                    set index 0
                                    while { $index < $size } {
                                        {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                                         -foreground $::ms::data($w,foreground);

                                        incr index
                                    }

                                    # Update the selected indexes list.
                                    set ::ms::data($w,selected_indexes) [list ]

                                    foreach index $checked_indexList {
                                        # Select 'index' by coloring it with the 'selected' colors.
                                        {*}$address itemconfigure $index -background $::ms::data($w,selectbackground) \
                                                                         -foreground $::ms::data($w,selectforeground);

                                        # Update the selected indexes list.
                                        lappend ::ms::data($w,selected_indexes) $index
                                    }
                                }
                            }

                            # Set the new 'preselected' index.
                            set ::ms::data($w,preselected_index) $last_checked

                            # Set the new 'anchor' index.
                            {*}$address selection anchor $last_checked

                            # Set the active style.
                            {*}$address configure -activestyle $::ms::current($w,activestyle)

                            # Activate the 'last_checked'.
                            {*}$address activate $last_checked

                            # Adjust the listbox viewport so that the 'last_checked' index will be viewable.
                            {*}$address see $last_checked

                            return ""
                        }
                    }
                }
                3   {
                    # Synopsis:
                    #
                    # *window* **selection** **clear** *first* *last*
                    # *window* **selection** **set**   *first* *last*
                    set option [lindex $args 0]
                    set first  [lindex $args 1]
                    set last   [lindex $args 2]

                    # Check the widget's physical state.
                    switch -- $::ms::current($w,state) {
                        disabled { return "" }
                    }

                    # Check if there are items associated to the listbox.
                    switch -- [llength $::ms::current($w,values)] {
                        0   { return "" }
                    }

                    # Get the listbox size.
                    set size [{*}$address size]

                    # Check if 'first' is a special word 'end'.
                    switch -nocase -- $first {
                        end     { set first [expr { $size-1 }] }
                        default {
                            # Check that 'first' is a positive integer value.
                            switch -- [string is integer -strict $first] {
                                0   {
                                    try {
                                        {*}$address index $first
                                    } on error {} {
                                        ::ms::Error "Invalid index, '$first'." $caller_info
                                    } on ok { result } {
                                        set first $result
                                    }
                                }
                                1   {
                                    if { $first < 0 } {
                                        set first 0
                                    } elseif { $first >= $size } {
                                        set first [expr { $size-1 }]
                                    }
                                }
                            }
                        }
                    }

                    # Check if 'last' is the special word 'end'.
                    switch -nocase -- $last {
                        end     { set last [expr { $size-1 }] }
                        default {
                            # Check that 'last' is a positive integer value.
                            switch -- [string is integer -strict $index] {
                                0   {
                                    try {
                                        {*}$address index $last
                                    } on error {} {
                                        ::ms::Error "Invalid index, '$last'." $caller_info
                                    } on ok { result } {
                                        set last $result
                                    }
                                }
                                1   {
                                    if { $last < 0 } {
                                        set last 0
                                    } elseif { $last >= $size } {
                                        set last [expr { $size-1 }]
                                    }
                                }
                            }
                        }
                    }

                    # Check that the 'first' index is smaller the the 'last' index.
                    if { $first > $last } {
                        # Memorize the 'first' index.
                        set index $first

                        # Switch the two indexes.
                        set first $last
                        set last  $index
                    }

                    # Check the 'option' provided.
                    switch -- $option {
                        clear {
                            # Synopsis:
                            #
                            # *window* **selection** **clear** *first* *last*

                            # If the 'preselected' index is not selected, color it with the 'not selected' colors.
                            if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
                                {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,background) \
                                                                                            -foreground $::ms::data($w,foreground);
                            }

                            # Check the 'selectmode'.
                            switch -- $::ms::current($w,selectmode) {
                                single   { return "" }
                                multiple {
                                    # Check if every selected index are inbetween the range delimited by 'first' and 'last' (inclusive)
                                    # or there are some selected index outside this range.
                                    set found 0
                                    foreach index $::ms::data($w,selected_indexes) {
                                        if { ($index >= $first) || ($index <= $last) } {
                                            continue
                                        } else {
                                            set found 1
                                            break
                                        }
                                    }

                                    # Check the 'found' variable.
                                    switch -- $found {
                                        0   {
                                            # Note: All the current selected indexes are inbetween the range delimited by
                                            #       'first' and 'last' (inclusive).

                                            # Get the current last selected index.
                                            set last_selected [lindex $::ms::data($w,selected_indexes) end]

                                            # Deselect every index inbetween 'first' and 'last' (inclusive) by coloring them
                                            # with the 'not selected' colors.
                                            set index $first
                                            while { $index <= $last } {
                                                {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                                                 -foreground $::ms::data($w,foreground);

                                                incr index
                                            }

                                            # Select the 'last_selected' index by coloring it with the 'selected' colors.
                                            {*}$address itemconfigure $last_selected -background $::ms::data($w,selectbackground) \
                                                                                     -foreground $::ms::data($w,selectforeground);

                                            # Update the selected indexes list.
                                            set ::ms::data($w,selected_indexes) [list $last_selected]
                                        }
                                        1   {
                                            # Note: At least one index is outside the range delimited by 'first' and 'last'.

                                            # Deselect every index inbetween 'first' and 'last' (inclusive) by coloring them
                                            # with the 'not selected' colors.
                                            set index $first
                                            while { $index <= $last } {
                                                {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                                                 -foreground $::ms::data($w,foreground);

                                                # Update the selected indexes list.
                                                set i [lsearch -exact $::ms::data($w,selected_indexes) $index]
                                                set ::ms::data($w,selected_indexes) [lremove $::ms::data($w,selected_indexes) $i]

                                                incr index
                                            }

                                            # Get the current last selected index.
                                            set last_selected [lindex $::ms::data($w,selected_indexes) end]
                                        }
                                    }
                                }
                            }

                            # Set the new 'preselected' index.
                            set ::ms::data($w,preselected_index) $last_selected

                            # Set the new 'anchor' index.
                            {*}$address selection anchor $last_selected

                            # Set the active style.
                            {*}$address configure -activestyle $::ms::current($w,activestyle)

                            # Activate the 'index'.
                            {*}$address activate $last_selected

                            # Adjust the listbox viewport so that the 'last_selected' index will be viewable.
                            {*}$address see $last_selected

                            return ""
                        }
                        set {
                            # Synopsis:
                            #
                            # *window* **selection** **set** *first* *last*

                            # If the 'preselected' index is not selected, color it with the 'not selected' colors.
                            if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
                                # Deselect the 'preselected' index by coloring it with the 'not selected' colors.
                                {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,background) \
                                                                                            -foreground $::ms::data($w,foreground);
                            }

                            # Check the 'selectmode'
                            switch -- $::ms::current($w,selectmode) {
                                single {
                                    # Note: The 'single' select mode doesn't allow more than one index selected at the time.
                                    #       We will select only the 'last' index and deselect everything else.

                                    # Check if the 'last' index is already selected or not.
                                    if { $last ni $::ms::data($w,selected_indexes) } {
                                        # Deselect every listbox index by coloring them with the 'not selected' colors.
                                        set index 0
                                        while { $index < $size } {
                                            {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                                             -foreground $::ms::data($w,foreground);

                                            incr index
                                        }

                                        # Select the 'last' index by coloring it with the 'selected' colors.
                                        {*}$address itemconfigure $last -background $::ms::data($w,selectbackground) \
                                                                        -foreground $::ms::data($w,selectforeground);

                                        # Update the selected indexes list.
                                        set ::ms::data($w,selected_indexes) [list $last]

                                        # Set the 'preselected' index.
                                        set ::ms::data($w,preselected_index) $last

                                        # Set the new 'anchor' index.
                                        {*}$address selection anchor $last

                                        # Set the active style.
                                        {*}$address configure -activestyle $::ms::current($w,activestyle)

                                        # Activate the 'last' index.
                                        {*}$address activate $last

                                        # Adjust the listbox viewport so that the 'last' index will be viewable.
                                        {*}$address see $last
                                    }
                                }
                                multiple {
                                    # Deselect every listbox index by coloring them with the 'not selected' colors.
                                    set index 0
                                    while { $index < $size } {
                                        {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                                         -foreground $::ms::data($w,foreground);

                                        incr index
                                    }

                                    # Update the selected indexes list.
                                    set ::ms::data($w,selected_indexes) [list ]

                                    # Iterate all the indexes inbetween the range delimited by 'first' and 'last' (inclusive).
                                    set index $first
                                    while { $index <= $last } {
                                        # Select 'index' by coloring it with the 'selected' colors.
                                        {*}$address itemconfigure $index -background $::ms::data($w,selectbackground) \
                                                                         -foreground $::ms::data($w,selectforeground);

                                        # Add 'index' to the selected indexes.
                                        lappend ::ms::data($w,selected_indexes) $index

                                        incr index
                                    }

                                    # Set the 'preselected' index.
                                    set ::ms::data($w,preselected_index) $last

                                    # Set the new 'anchor' index.
                                    {*}$address selection anchor $last

                                    # Set the active style.
                                    {*}$address configure -activestyle $::ms::current($w,activestyle)

                                    # Activate the 'last' index.
                                    {*}$address activate $last

                                    # Adjust the listbox viewport so that the 'last' index will be viewable.
                                    {*}$address see $last
                                }
                            }

                            return ""
                        }
                    }
                }
                default { ::ms::Error "Invalid number of arguments." $caller_info }
            }
        }
        size {
            # Synopsis:
            #
            # *window* **size**
            switch -- [llength $args] {
                0   {
                    # Execute the command.
                    return [{*}$address $size]
                }
                default { ::ms::Error "Invalid number of arguments." $caller_info }
            }
        }
        state {
            # Synopsis:
            #
            # *window* **state**
            # *window* **state** *statespec*
            switch -- [llength $args] {
                0   {
                    # Synopsis:
                    #
                    # *window* **state**

                    # Execute the command.
                    return [lsort -increasing -dictionary $::ms::data($w,statespec)]
                }
                1   {
                    # Synopsis:
                    #
                    # *window* **state** *statespec*
                    set statespec [lindex $args 0]

                    switch -- $statespec {
                        ""      -
                        normal  { set statespec $::ms::data(statespec,normal) }
                        default {
                            foreach state $statespec {
                                switch -- [::ms::Check_State $state] {
                                    invalid { ::ms::Error "Invalid statespec, '$state'." $caller_info }
                                }
                            }
                        }
                    }

                    # Change the statespec and register the states that have changed.
                    set states_that_have_changed [list ]
                    foreach state $statespec {
                        if { $state ni $::ms::data($w,statespec) } {
                            # Note: The state analized is different than its equivalent currently active (old state).
                            #       For example 'disabled' (state) and '!disabled' (old state).

                            # Get the old state as the inverse of the new state.
                            switch -glob -- $state {
                                "!*"    { set old_state [string trimleft $state "!"] }
                                default { set old_state [string cat      "!" $state] }
                            }

                            # Update the current statespec old state with the new state.
                            set index [lsearch -exact $::ms::data($w,statespec) $old_state]

                            # No need to check if 'index' is '-1'.
                            set ::ms::data($w,statespec) [lreplace $::ms::data($w,statespec) $index $index $state]

                            # Add the old state to the list containing the states that have changed.
                            lappend states_that_have_changed $old_state
                        }
                    }

                    #######################################
                    ##                                   ##
                    ##     UPDATE THE WIDGET'S STATE     ##
                    ##                                   ##
                    #######################################

                    # Note: 'borderwidth', 'columns', 'cursor', ''font', 'justify', 'relief' and 'rows'
                    #       are not allowed to change if the statespec changes.

                    # Note: Tk listboxes don't understands styles, at least not natively.
                    #       No internal styles needs to be created.

                    # background
                    switch -- $::ms::managed_by($w,background) {
                        developer { set ::ms::data($w,background) $::ms::current($w,background) }
                        Tk        { set ::ms::data($w,background) [_ttk_style lookup $::ms::current($w,style) -background $::ms::data($w,statespec) $::ms::default($w,background)] }
                    }

                    # bordercolor
                    switch -- $::ms::managed_by($w,bordercolor) {
                        developer { set ::ms::data($w,bordercolor) $::ms::current($w,bordercolor) }
                        Tk        { set ::ms::data($w,bordercolor) [_ttk_style lookup $::ms::current($w,style) -bordercolor $::ms::data($w,statespec) $::ms::default($w,bordercolor)] }
                    }

                    # foreground
                    switch -- $::ms::managed_by($w,foreground) {
                        developer { set ::ms::data($w,foreground) $::ms::current($w,foreground) }
                        Tk        { set ::ms::data($w,foreground) [_ttk_style lookup $::ms::current($w,style) -foreground $::ms::data($w,statespec) $::ms::default($w,foreground)] }
                    }

                    # preselectbackground
                    switch -- $::ms::managed_by($w,preselectbackground) {
                        developer { set ::ms::data($w,preselectbackground) $::ms::current($w,preselectbackground) }
                        Tk        { set ::ms::data($w,preselectbackground) [_ttk_style lookup $::ms::current($w,style) -preselectbackground $::ms::data($w,statespec) $::ms::default($w,preselectbackground)] }
                    }

                    # preselectforeground
                    switch -- $::ms::managed_by($w,preselectforeground) {
                        developer { set ::ms::data($w,preselectforeground) $::ms::current($w,preselectforeground) }
                        Tk        { set ::ms::data($w,preselectforeground) [_ttk_style lookup $::ms::current($w,style) -preselectforeground $::ms::data($w,statespec) $::ms::default($w,preselectforeground)] }
                    }

                    # selectbackground
                    switch -- $::ms::managed_by($w,selectbackground) {
                        developer { set ::ms::data($w,selectbackground) $::ms::current($w,selectbackground) }
                        Tk        { set ::ms::data($w,selectbackground) [_ttk_style lookup $::ms::current($w,style) -selectbackground $::ms::data($w,statespec) $::ms::default($w,selectbackground)] }
                    }

                    # selectborderwidth
                    switch -- $::ms::managed_by($w,selectborderwidth) {
                        developer { set ::ms::data($w,selectborderwidth) $::ms::current($w,selectborderwidth) }
                        Tk        { set ::ms::data($w,selectborderwidth) [_ttk_style lookup $::ms::current($w,style) -selectborderwidth $::ms::data($w,statespec) $::ms::default($w,selectborderwidth)] }
                    }

                    # selectforeground
                    switch -- $::ms::managed_by($w,selectforeground) {
                        developer { set ::ms::data($w,selectforeground) $::ms::current($w,selectforeground) }
                        Tk        { set ::ms::data($w,selectforeground) [_ttk_style lookup $::ms::current($w,style) -selectforeground $::ms::data($w,statespec) $::ms::default($w,selectforeground)] }
                    }

                    set listbox_options [list         -background $::ms::data($w,background) \
                                              -disabledforeground $::ms::data($w,foreground) \
                                                      -foreground $::ms::data($w,foreground) \
                                                -selectbackground $::ms::data($w,selectbackground) \
                                               -selectborderwidth $::ms::data($w,selectborderwidth) \
                                                -selectforeground $::ms::data($w,selectforeground)];

                    # Note: The '-bordercolor' option is not understanded by Tk listboxes, but is made available trough
                    #       a carefull use of the '-borderwidth', '-highlightbackground', '-highlightcolor',
                    #       '-highlightthickness' and '-relief' options in a way that make the bordercolor option behave
                    #       like it behaves in other widgets that understands the bordercolor.

                    # Check the 'relief' type.
                    switch -- $::ms::current($w,relief) {
                        flat  -
                        solid {
                            lappend listbox_options -highlightbackground $::ms::data($w,bordercolor) \
                                                         -highlightcolor $::ms::data($w,bordercolor);
                        }
                        default {
                            lappend listbox_options -highlightbackground $::ms::data($w,background) \
                                                         -highlightcolor $::ms::data($w,background);
                        }
                    }

                    # Check if the widget is scrollable or not.
                    switch -- $::ms::current($w,scrollable) {
                        false {
                            interp invokehidden {} $w configure {*}$listbox_options

                            # Recolor each index with the appropriate colors.
                            set index 0
                            while { $index < [interp invokehidden {} $w size] } {
                                if { $index in $::ms::data($w,selected_indexes) } {
                                    interp invokehidden {} $w itemconfigure $index -background $::ms::data($w,selectbackground) \
                                                                                   -foreground $::ms::data($w,selectforeground);
                                } elseif { $index == $::ms::data($w,preselected_index) } {
                                    interp invokehidden {} $w itemconfigure $index -background $::ms::data($w,preselectbackground) \
                                                                                   -foreground $::ms::data($w,preselectforeground);
                                } else {
                                    interp invokehidden {} $w itemconfigure $index -background $::ms::data($w,background) \
                                                                                   -foreground $::ms::data($w,foreground);
                                }

                                incr index
                            }
                        }
                        true {
                            interp invokehidden {} $w state $::ms::data($w,statespec)
                            $w.fake_x state $::ms::data($w,statespec)
                            $w.fake_y state $::ms::data($w,statespec)
                            $w.listbox configure {*}$listbox_options

                            # Recolor each index with the appropriate colors.
                            set index 0
                            while { $index < [$w.listbox size] } {
                                if { $index in $::ms::data($w,selected_indexes) } {
                                    $w.listbox itemconfigure $index -background $::ms::data($w,selectbackground) \
                                                                    -foreground $::ms::data($w,selectforeground);
                                } elseif { $index == $::ms::data($w,preselected_index) } {
                                    $w.listbox itemconfigure $index -background $::ms::data($w,preselectbackground) \
                                                                    -foreground $::ms::data($w,preselectforeground);
                                } else {
                                    $w.listbox itemconfigure $index -background $::ms::data($w,background) \
                                                                    -foreground $::ms::data($w,foreground);
                                }

                                incr index
                            }
                        }
                    }

                    return $states_that_have_changed
                }
                default { ::ms::Error "Invalid number of arguments." $caller_info }
            }
        }
        style {
            # Synopsis:
            #
            # *window* **style**
            switch -- [llength $args] {
                0   {
                    # Execute the command.
                    return $::ms::current($w,style)
                }
                default { ::ms::Error "Invalid number of arguments." $caller_info }
            }
        }
        xview {
            # Synopsis:
            #
            # *window* **xview**
            # *window* **xview** *index*
            # *window* **xview** **moveto** *fraction*
            # *window* **xview** **scroll** *number* *what*

            # Check if the widget is scrollable or not.
            switch -- $::ms::current($w,scrollable) {
                false {
                    # Check if the simple listbox is linked to an horizontal scrollbar.
                    switch -- $::ms::current($w,xscrollcommand) {
                        ""      { return "" }
                        default { set address [list interp invokehidden {} $w] }
                    }
                }
                true {
                    # Check if the widget has an active horizontal scrollbar.
                    switch -- $::ms::data($w,scrollx) {
                        off { return "" }
                        on  { set address [list $w.listbox] }
                    }
                }
            }

            # Check the args provided.
            switch -- [llength $args] {
                0   {
                    # Synopsis:
                    #
                    # *window* **xview**

                    # Execute the command.
                    return [{*}$address xview]
                }
                1   {
                    # Synopsis:
                    #
                    # *window* **xview** *index*
                    set index $args

                    try {
                        {*}$address xview $index
                    } on error { errortext errorcode } {
                        ::ms::Error "$errortext" $caller_info
                    } on ok {} {
                        return ""
                    }
                }
                2   {
                    # Synopsis:
                    #
                    # *window* **xview** **moveto** *fraction*
                    set option   [lindex $args 0]
                    set fraction [lindex $args 1]

                    # Check the 'option' provided.
                    switch -- $option {
                        moveto  {}
                        default { ::ms::Error "Invalid option, '$option'." $caller_info }
                    }

                    # Check that the 'fraction' provided is a double.
                    switch -- [string is double -strict $fraction] {
                        0   { ::ms::Error "Invalid value, '$fraction'." $caller_info }
                        1   {
                            # Check that the 'fraction' provided is in the range [0,1.0].
                            # Truncate if necessary.
                            if { $fraction < 0 } {
                                set fraction 0
                            } elseif { $fraction > 1.0 } {
                                set fraction 1.0
                            }
                        }
                    }

                    # Execute the command.
                    {*}$address xview moveto $fraction

                    return ""
                }
                3   {
                    # Synopsis:
                    #
                    # *window* **xview** **scroll** *number* *what*
                    set option [lindex $args 0]
                    set number [lindex $args 1]
                    set what   [lindex $args 2]

                    # Check the 'option' provided.
                    switch -- $option {
                        scroll  {}
                        default { ::ms::Error "Invalid option, '$option'." $caller_info }
                    }

                    # Check the 'number' provided.
                    switch -- [string is integer -strict $number] {
                        0   { ::ms::Error "Invalid value, '$number'." $caller_info }
                    }

                    # Check the 'what' provided.
                    switch -- $what {
                        units   -
                        pages   {}
                        default { ::ms::Error "Invalid value, '$what'." $caller_info }
                    }

                    # Execute the command.
                    {*}$address xview scroll $number $what

                    return ""
                }
                default { ::ms::Error "Invalid number of arguments." $caller_info }
            }
        }
        yview {
            # Synopsis:
            #
            # *window* **yview**
            # *window* **yview** *index*
            # *window* **yview** **moveto** *fraction*
            # *window* **yview** **scroll** *number* *what*

            # Check if the widget is scrollable or not.
            switch -- $::ms::current($w,scrollable) {
                false {
                    # Check if the simple listbox is linked to a vertical scrollbar.
                    switch -- $::ms::current($w,yscrollcommand) {
                        ""      { return "" }
                        default { set address [list interp invokehidden {} $w] }
                    }
                }
                true {
                    # Check if the widget has an active vertical scrollbar.
                    switch -- $::ms::data($w,scrolly) {
                        off { return "" }
                        on  { set address [list $w.listbox] }
                    }
                }
            }

            # Check the args provided.
            switch -- [llength $args] {
                0   {
                    # Synopsis:
                    #
                    # *window* **yview**

                    # Execute the command.
                    return [{*}$address yview]
                }
                1   {
                    # Synopsis:
                    #
                    # *window* **yview** *index*
                    set index $args

                    try {
                        {*}$address yview $index
                    } on error { errortext errorcode } {
                        ::ms::Error "$errortext" $caller_info
                    } on ok {} {
                        return ""
                    }
                }
                2   {
                    # Synopsis:
                    #
                    # *window* **yview** **moveto** *fraction*
                    set option   [lindex $args 0]
                    set fraction [lindex $args 1]

                    # Check the 'option' provided.
                    switch -- $option {
                        moveto  {}
                        default { ::ms::Error "Invalid option, '$option'." $caller_info }
                    }

                    # Check that the 'fraction' provided is a double.
                    switch -- [string is double -strict $fraction] {
                        0   { ::ms::Error "Invalid value, '$fraction'." $caller_info }
                        1   {
                            # Check that the 'fraction' provided is in the range [0,1.0].
                            # Truncate if necessary.
                            if { $fraction < 0 } {
                                set fraction 0
                            } elseif { $fraction > 1.0 } {
                                set fraction 1.0
                            }
                        }
                    }

                    # Execute the command.
                    {*}$address yview moveto $fraction

                    return ""
                }
                3   {
                    # Synopsis:
                    #
                    # *window* **yview** **scroll** *number* *what*
                    set option [lindex $args 0]
                    set number [lindex $args 1]
                    set what   [lindex $args 2]

                    # Check the 'option' provided.
                    switch -- $option {
                        scroll  {}
                        default { ::ms::Error "Invalid option, '$option'." $caller_info }
                    }

                    # Check the 'number' provided.
                    switch -- [string is integer -strict $number] {
                        0   { ::ms::Error "Invalid value, '$number'." $caller_info }
                    }

                    # Check the 'what' provided.
                    switch -- $what {
                        units   -
                        pages   {}
                        default { ::ms::Error "Invalid value, '$what'." $caller_info }
                    }

                    # Execute the command.
                    {*}$address yview scroll $number $what

                    return ""
                }
                default { ::ms::Error "Invalid number of arguments." $caller_info }
            }
        }
        default { ::ms::Error "Invalid widget's option, '$cmd'." $caller_info }
    }
}

#################################
##                             ##
##     WIDGET STYLE UPDATE     ##
##                             ##
#################################

## Style_Update
#
# Update any listbox widget that have stylename as its style.
#
# Where:
#
# stylename     Should be a string that specifies the stylename that was updated.
#
# caller_info   Should be the information on the developer command that generated the call to this procedure.
#
# It doesn't return anything.
proc ::ms::listbox::Style_Update { stylename caller_info } {
    # Update all the listbox widgets that have stylename as a style.
    foreach w $::ms::style($stylename,listbox,addrs) {
        # Set the default value for each styleable option and if the option is managed by Tk, set also its current value.
        foreach option $::ms::listbox(styleable,options) {
            set ::ms::default($w,$option) $::ms::styleopt($::ms::theme,Listbox,$option)

            switch -- $::ms::managed_by($w,$option) {
                Tk  {
                    switch -- [info exists ::ms::styleopt($::ms::theme,$stylename,$option)] {
                        0   { set ::ms::current($w,$option) $::ms::default($w,$option) }
                        1   { set ::ms::current($w,$option) $::ms::styleopt($::ms::theme,$stylename,$option) }
                    }
                }
            }
        }

        # Check the widget's physical state and set the cursor accordingly.
        switch -- $::ms::current($w,state) {
            disabled { set cursor arrow }
            normal   { set cursor $::ms::current($w,cursor) }
        }

        #######################################
        ##                                   ##
        ##     UPDATE THE WIDGET'S STYLE     ##
        ##                                   ##
        #######################################

        # Note: 'borderwidth', 'columns', 'cursor', 'font', 'justify', 'relief' and 'rows'
        #       are not allowed to change if the statespec changes.

        # background
        switch -- $::ms::managed_by($w,background) {
            developer { set ::ms::data($w,background) $::ms::current($w,background) }
            Tk        { set ::ms::data($w,background) [_ttk_style lookup $::ms::current($w,style) -background $::ms::data($w,statespec) $::ms::default($w,background)] }
        }

        # bordercolor
        switch -- $::ms::managed_by($w,bordercolor) {
            developer { set ::ms::data($w,bordercolor) $::ms::current($w,bordercolor) }
            Tk        { set ::ms::data($w,bordercolor) [_ttk_style lookup $::ms::current($w,style) -bordercolor $::ms::data($w,statespec) $::ms::default($w,bordercolor)] }
        }

        # foreground
        switch -- $::ms::managed_by($w,foreground) {
            developer { set ::ms::data($w,foreground) $::ms::current($w,foreground) }
            Tk        { set ::ms::data($w,foreground) [_ttk_style lookup $::ms::current($w,style) -foreground $::ms::data($w,statespec) $::ms::default($w,foreground)] }
        }

        # preselectbackground
        switch -- $::ms::managed_by($w,preselectbackground) {
            developer { set ::ms::data($w,preselectbackground) $::ms::current($w,preselectbackground) }
            Tk        { set ::ms::data($w,preselectbackground) [_ttk_style lookup $::ms::current($w,style) -preselectbackground $::ms::data($w,statespec) $::ms::default($w,preselectbackground)] }
        }

        # preselectforeground
        switch -- $::ms::managed_by($w,preselectforeground) {
            developer { set ::ms::data($w,preselectforeground) $::ms::current($w,preselectforeground) }
            Tk        { set ::ms::data($w,preselectforeground) [_ttk_style lookup $::ms::current($w,style) -preselectforeground $::ms::data($w,statespec) $::ms::default($w,preselectforeground)] }
        }

        # selectbackground
        switch -- $::ms::managed_by($w,selectbackground) {
            developer { set ::ms::data($w,selectbackground) $::ms::current($w,selectbackground) }
            Tk        { set ::ms::data($w,selectbackground) [_ttk_style lookup $::ms::current($w,style) -selectbackground $::ms::data($w,statespec) $::ms::default($w,selectbackground)] }
        }

        # selectborderwidth
        switch -- $::ms::managed_by($w,selectborderwidth) {
            developer { set ::ms::data($w,selectborderwidth) $::ms::current($w,selectborderwidth) }
            Tk        { set ::ms::data($w,selectborderwidth) [_ttk_style lookup $::ms::current($w,style) -selectborderwidth $::ms::data($w,statespec) $::ms::default($w,selectborderwidth)] }
        }

        # selectforeground
        switch -- $::ms::managed_by($w,selectforeground) {
            developer { set ::ms::data($w,selectforeground) $::ms::current($w,selectforeground) }
            Tk        { set ::ms::data($w,selectforeground) [_ttk_style lookup $::ms::current($w,style) -selectforeground $::ms::data($w,statespec) $::ms::default($w,selectforeground)] }
        }

        # Set the listbox options.
        set listbox_options [list         -background $::ms::data($w,background) \
                                              -cursor $cursor \
                                  -disabledforeground $::ms::data($w,foreground) \
                                                -font $::ms::current($w,font) \
                                          -foreground $::ms::data($w,foreground) \
                                              -height $::ms::current($w,rows) \
                                             -justify $::ms::current($w,justify) \
                                    -selectbackground $::ms::data($w,selectbackground) \
                                   -selectborderwidth $::ms::data($w,selectborderwidth) \
                                    -selectforeground $::ms::data($w,selectforeground) \
                                               -width $::ms::current($w,columns)];

        # Note: The '-bordercolor' option is not understanded by Tk listboxes, but is made available trough
        #       a carefull use of the '-borderwidth', '-highlightbackground', '-highlightcolor',
        #       '-highlightthickness' and '-relief' options in a way that make the bordercolor option behave
        #       like it behaves in other widgets that understands the bordercolor.

        # Check the 'relief' type.
        switch -- $::ms::current($w,relief) {
            flat  -
            solid {
                lappend listbox_options         -borderwidth 0 \
                                        -highlightbackground $::ms::data($w,bordercolor) \
                                             -highlightcolor $::ms::data($w,bordercolor) \
                                         -highlightthickness $::ms::current($w,borderwidth) \
                                                     -relief flat;
            }
            default {
                lappend listbox_options         -borderwidth $::ms::current($w,borderwidth) \
                                        -highlightbackground $::ms::data($w,background) \
                                             -highlightcolor $::ms::data($w,background) \
                                         -highlightthickness 0 \
                                                     -relief $::ms::current($w,relief);
            }
        }

        # Check if the widget is scrollable or not.
        switch -- $::ms::current($w,scrollable) {
            false {
                ############################
                ##                        ##
                ##     SIMPLE LISTBOX     ##
                ##                        ##
                ############################

                #####################
                ##                 ##
                ##     LISTBOX     ##
                ##                 ##
                #####################

                # Note: Tk listboxes don't understands styles, at least not natively.
                #       No internal styles needs to be created.

                # Apply the changes.
                interp invokehidden {} $w configure {*}$listbox_options

                ##############################################
                ##                                          ##
                ##     RECOLOR EVERY INDEX IF NECESSARY     ##
                ##                                          ##
                ##############################################

                # Check if the listbox have any items.
                switch -- [llength $::ms::current($w,values)] {
                    0       {}
                    default {
                        # Deselect every listbox index by coloring them with the 'not selected' colors.
                        set index 0
                        while { $index < [interp invokehidden {} $w size] } {
                            interp invokehidden {} $w itemconfigure $index -background $::ms::data($w,background) \
                                                                           -foreground $::ms::data($w,foreground);

                            incr index
                        }

                        # Select any previously selected indexes by coloring them with the 'selected' colors.
                        foreach index $::ms::data($w,selected_indexes) {
                            interp invokehidden {} $w itemconfigure $index -background $::ms::data($w,selectbackground) \
                                                                           -foreground $::ms::data($w,selectforeground);
                        }

                        # Check if the 'preselected' index is also a selected index.
                        if { $::ms::data($w,preselected_index) in $::ms::data($w,selected_indexes) } {
                            # Set the active style.
                            interp invokehidden {} $w configure -activestyle $::ms::current($w,activestyle)

                            # Activate the 'preselected' index.
                            interp invokehidden {} $w activate $::ms::data($w,preselected_index)
                        } else {
                            # Color the 'preselected' index with the 'preselected' colors.
                            interp invokehidden {} $w itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,preselectbackground) \
                                                                                                      -foreground $::ms::data($w,preselectforeground);

                            # Remove the active style.
                            interp invokehidden {} $w configure -activestyle none
                        }
                    }
                }
            }
            true {
                ################################
                ##                            ##
                ##     SCROLLABLE LISTBOX     ##
                ##                            ##
                ################################

                ##################
                ##              ##
                ##     HULL     ##
                ##              ##
                ##################

                # Set the hull object style name.
                set ::ms::style($w,hull) [string cat "_sb=" $::ms::current($w,shellbackground) \
                                                     ".TFrame"];

                # If needed, create the hull object style name.
                if { $::ms::style($w,hull) ni $::ms::style($::ms::theme,created_by_mustang) } {
                    _ttk_style configure $::ms::style($w,hull) -background $::ms::current($w,shellbackground)

                    # Add the hull object style name to the theme styles list created by mustang.
                    lappend ::ms::style($::ms::theme,created_by_mustang) $::ms::style($w,hull)
                }

                # Initialize the hull object mapping.
                set mapping [list ]

                # shellbackground
                switch -- $::ms::managed_by($w,shellbackground) {
                    developer { lappend mapping -background [list pressed $::ms::current($w,shellbackground)] }
                    Tk  {
                        # Check if a 'shellbackground' mapping exists for '::ms::current($w,style)'.
                        switch -- [info exists ::ms::stylemap($::ms::theme,$::ms::current($w,style),shellbackground)] {
                            1   { lappend mapping -background $::ms::stylemap($::ms::theme,$::ms::current($w,style),shellbackground) }
                        }
                    }
                }

                # If needed, create the hull object mapping.
                if { $mapping ni $::ms::stylemap($::ms::theme,created_by_mustang) } {
                    _ttk_style map $::ms::style($w,hull) {*}$mapping

                    # Add the hull object mapping to the stylemap list containing all the mappings
                    # created by mustang for the current theme.
                    lappend ::ms::stylemap($::ms::theme,created_by_mustang) $mapping
                }

                # Apply the changes.
                interp invokehidden {} $w configure -style $::ms::style($w,hull)

                #####################
                ##                 ##
                ##     LISTBOX     ##
                ##                 ##
                #####################

                # Note: Tk listboxes don't understands styles, at least not natively.
                #       No internal styles needs to be created.

                # Apply the changes.
                $w.listbox configure {*}$listbox_options

                ########################
                ##                    ##
                ##     SCROLLBARS     ##
                ##                    ##
                ########################

                # Update the fake scrollbars.
                $w.fake_x configure -height $::ms::size($::ms::theme,scrollbar) \
                                     -style $::ms::style($w,hull);

                $w.fake_y configure -style $::ms::style($w,hull) \
                                    -width $::ms::size($::ms::theme,scrollbar);

                # Update the scrollbars.
                ::ms::listbox::Scrollbar_Update $w

                ##############################################
                ##                                          ##
                ##     RECOLOR EVERY INDEX IF NECESSARY     ##
                ##                                          ##
                ##############################################

                # Check if the listbox have any items.
                switch -- [llength $::ms::current($w,values)] {
                    0       {}
                    default {
                        # Deselect every listbox index by coloring them with the 'not selected' colors.
                        set index 0
                        while { $index < [$w.listbox size] } {
                            $w.listbox itemconfigure $index -background $::ms::data($w,background) \
                                                            -foreground $::ms::data($w,foreground);

                            incr index
                        }

                        # Select any previously selected indexes by coloring them with the 'selected' colors.
                        foreach index $::ms::data($w,selected_indexes) {
                            $w.listbox itemconfigure $index -background $::ms::data($w,selectbackground) \
                                                            -foreground $::ms::data($w,selectforeground);
                        }

                        # Check if the 'preselected' index is also a selected index.
                        if { $::ms::data($w,preselected_index) in $::ms::data($w,selected_indexes) } {
                            # Set the active style.
                            $w.listbox configure -activestyle $::ms::current($w,activestyle)

                            # Activate the 'preselected' index.
                            $w.listbox activate $::ms::data($w,preselected_index)
                        } else {
                            # Color the 'preselected' index with the 'preselected' colors.
                            $w.listbox itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,preselectbackground) \
                                                                                       -foreground $::ms::data($w,preselectforeground);

                            # Remove the active style.
                            $w.listbox configure -activestyle none
                        }
                    }
                }
            }
        }
    }

    return ""
}

######################################
##                                  ##
##     EVENT RELATED PROCEDURES     ##
##                                  ##
######################################

## Destroy
#
# Manage the **Destroy** event on a listbox widget.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::listbox::Destroy { w } {
    # Get the short address related to the widget's real address.
    set short_addr $::ms::addr($w,short)

    # Destroy the aliased widget's pathcommands.
    foreach token $::ms::data($w,token) {
        interp alias {} $token {}
    }

    # Remove the widget's short address from the list of all available short addresses.
    set index [lsearch -exact $::ms::addr(shorts) $short_addr]
    switch -- $index {
        -1      {}
        default { set ::ms::addr(shorts) [lremove $::ms::addr(shorts) $index] }
    }

    # Remove the widget's real address from the listbox classtype real address list.
    set index [lsearch -exact $::ms::addr(listbox,classtype) $w]
    switch -- $index {
        -1      {}
        default { set ::ms::addr(listbox,classtype) [lremove $::ms::addr(listbox,classtype) $index] }
    }

    # Remove the widget's real address from the class list that contains all the widgets real address list
    # with class '::ms::current($w,class)'.
    set index [lsearch -exact $::ms::class($::ms::current($w,class),addrs) $w]
    switch -- $index {
        -1      {}
        default { set ::ms::class($::ms::current($w,class),addrs) [lremove $::ms::class($::ms::current($w,class),addrs) $index] }
    }

    # If needed, remove the '::ms::current($w,class)' from the class list that contains all the available classes.
    switch -- [llength $::ms::class($::ms::current($w,class),addrs)] {
        0   {
            set index [lsearch -exact $::ms::data(classes) $::ms::current($w,class)]
            switch -- $index {
                -1      {}
                default { set ::ms::data(classes) [lremove $::ms::data(classes) $index] }
            }

            # Remove also the '::ms::class($::ms::current($w,class),addrs)' variable.
            unset -nocomplain -- ::ms::class($::ms::current($w,class),addrs)
        }
    }

    # Remove the widget's real address from the style list that contains all the listbox classtype real addresses
    # with style '::ms::current($w,style)'.
    set index [lsearch -exact $::ms::style($::ms::current($w,style),listbox,addrs) $w]
    switch -- $index {
        -1      {}
        default { set ::ms::style($::ms::current($w,style),listbox,addrs) [lremove $::ms::style($::ms::current($w,style),listbox,addrs) $index] }
    }

    # If needed, remove the '::ms::current($w,style)' from the style list that contains all the available styles
    # for the listbox classtype.
    switch -- [llength $::ms::style($::ms::current($w,style),listbox,addrs)] {
        0   {
            set index [lsearch -exact $::ms::style(listbox,classtype) $::ms::current($w,style)]
            switch -- $index {
                -1      {}
                default { set ::ms::style(listbox,classtype) [lremove $::ms::style(listbox,classtype) $index] }
            }
        }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        true {
            ################################
            ##                            ##
            ##     SCROLLABLE LISTBOX     ##
            ##                            ##
            ################################

            # Remove the widget's real address from the megawidget real address list.
            set index [lsearch -exact $::ms::addr(megawidgets) $w]
            switch -- $index {
                -1      {}
                default { set ::ms::addr(megawidgets) [lremove $::ms::addr(megawidgets) $index] }
            }

            # Remove the widget's real address from the megawidget scrollable real address list.
            set index [lsearch -exact $::ms::addr(megawidgets,scrollable) $w]
            switch -- $index {
                -1      {}
                default { set ::ms::addr(megawidgets,scrollable) [lremove $::ms::addr(megawidgets,scrollable) $index] }
            }
        }
    }

    # Destroy every widget's variables previously created.
    unset -nocomplain -- ::ms::addr($short_addr,real) \
                         ::ms::addr($w,short) \
                         ::ms::addr($w.fake_x,short) \
                         ::ms::addr($w.fake_y,short) \
                         ::ms::addr($w.listbox,short) \
                         ::ms::addr($w.x,short) \
                         ::ms::addr($w.y,short);

    unset -nocomplain -- ::ms::addr($w,border) \
                         ::ms::addr($w,toplevel) \
                         ::ms::addr($w,widget);

    unset -nocomplain -- ::ms::current($w,activestyle) \
                         ::ms::current($w,background) \
                         ::ms::current($w,bordercolor) \
                         ::ms::current($w,borderwidth) \
                         ::ms::current($w,class) \
                         ::ms::current($w,columns) \
                         ::ms::current($w,cursor) \
                         ::ms::current($w,exportselection) \
                         ::ms::current($w,font) \
                         ::ms::current($w,foreground) \
                         ::ms::current($w,justify) \
                         ::ms::current($w,relief) \
                         ::ms::current($w,rows) \
                         ::ms::current($w,scrollable) \
                         ::ms::current($w,selectbackground) \
                         ::ms::current($w,selectborderwidth) \
                         ::ms::current($w,selectforeground) \
                         ::ms::current($w,selectmode) \
                         ::ms::current($w,shellbackground) \
                         ::ms::current($w,state) \
                         ::ms::current($w,style) \
                         ::ms::current($w,takefocus) \
                         ::ms::current($w,values) \
                         ::ms::current($w,xscrollcommand) \
                         ::ms::current($w,yscrollcommand);

    unset -nocomplain -- ::ms::data($w,classtype) \
                         ::ms::data($w,preselected_index) \
                         ::ms::data($w,scrollx) \
                         ::ms::data($w,scrolly) \
                         ::ms::data($w,selected_indexes) \
                         ::ms::data($w,statespec) \
                         ::ms::data($w,token);

    unset -nocomplain -- ::ms::default($w,activestyle) \
                         ::ms::default($w,background) \
                         ::ms::default($w,bordercolor) \
                         ::ms::default($w,borderwidth) \
                         ::ms::default($w,class) \
                         ::ms::default($w,columns) \
                         ::ms::default($w,cursor) \
                         ::ms::default($w,exportselection) \
                         ::ms::default($w,font) \
                         ::ms::default($w,foreground) \
                         ::ms::default($w,justify) \
                         ::ms::default($w,relief) \
                         ::ms::default($w,rows) \
                         ::ms::default($w,scrollable) \
                         ::ms::default($w,selectbackground) \
                         ::ms::default($w,selectborderwidth) \
                         ::ms::default($w,selectforeground) \
                         ::ms::default($w,selectmode) \
                         ::ms::default($w,shellbackground) \
                         ::ms::default($w,state) \
                         ::ms::default($w,style) \
                         ::ms::default($w,takefocus) \
                         ::ms::default($w,values) \
                         ::ms::default($w,xscrollcommand) \
                         ::ms::default($w,yscrollcommand);

    unset -nocomplain -- ::ms::managed_by($w,background) \
                         ::ms::managed_by($w,bordercolor) \
                         ::ms::managed_by($w,borderwidth) \
                         ::ms::managed_by($w,columns) \
                         ::ms::managed_by($w,cursor) \
                         ::ms::managed_by($w,font) \
                         ::ms::managed_by($w,foreground) \
                         ::ms::managed_by($w,justify) \
                         ::ms::managed_by($w,relief) \
                         ::ms::managed_by($w,rows) \
                         ::ms::managed_by($w,selectbackground) \
                         ::ms::managed_by($w,selectborderwidth) \
                         ::ms::managed_by($w,selectforeground) \
                         ::ms::managed_by($w,shellbackground);

    unset -nocomplain -- ::ms::style($w,hull)

    return ""
}

## FocusIn
#
# Manage the **FocusIn** event on a listbox widget.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::listbox::FocusIn { w } {
    # Check if there are items associated to the listbox.
    switch -- [llength $::ms::current($w,values)] {
        0   { return "" }
    }

    # Change the widget's dynamic state to 'focus'.
    ::ms::listbox::Pathname_Cmd $w state [list focus]

    return ""
}

## FocusOut
#
# Manage the **FocusOut** event on a listbox widget.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::listbox::FocusOut { w } {
    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false { set address [list interp invokehidden {} $w] }
        true  { set address [list $w.listbox] }
    }

    # Set the new 'preselected' index as the last selected one.
    set ::ms::data($w,preselected_index) [lindex $::ms::data($w,selected_indexes) end]

    # Change the widget state to '!focus'.
    ::ms::listbox::Pathname_Cmd $w state [list !focus]

    # If the 'preselected' index is not selected, color it with the 'not selected' colors.
    if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
        # Deselect the 'preselected' index by coloring it with the 'not selected' colors.
        {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,background) \
                                                                    -foreground $::ms::data($w,foreground);

        # Set the new 'preselected' index as the last selected one.
        set ::ms::data($w,preselected_index) [lindex $::ms::data($w,selected_indexes) end]
    }

    # Remove the active style.
    {*}$address configure -activestyle none

    # Unset the temporary processed indexes list, if any.
    unset -nocomplain -- ::ms::temp(listbox,processed_indexes)

    return ""
}

## Leave
#
# Manage the **Leave** event on a listbox widget.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::listbox::Leave { w } {
    # Change the widget's dynamic state to '!hover'.
    ::ms::listbox::Pathname_Cmd $w state [list !hover]

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false { set address [list interp invokehidden {} $w] }
        true  { set address [list $w.listbox] }
    }

    # If the 'preselected' index is not a selected index, color it with the 'not selected' colors.
    if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
        {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,background) \
                                                                    -foreground $::ms::data($w,foreground);

        # Set the new 'preselected' index as the last selected one.
        set ::ms::data($w,preselected_index) [lindex $::ms::data($w,selected_indexes) end]
    }

    # Remove the active style.
    {*}$address configure -activestyle none

    return ""
}

## Motion
#
# Manage the **Motion** event on a listbox widget by graphically preselecting the item under the mouse pointer.
#
# Where:
#
# w      Should be the widget's real address involved.
#
# x, y   Should be the (x,y) mouse pointer relative coordinates at the time of the event.
#        These values should be provided by the **%x** and **%y** binding options of the **Motion** event.
#
# It doesn't return anything.
proc ::ms::listbox::Motion { w x y } {
    # Check the widget's physical state.
    switch -- $::ms::current($w,state) {
        disabled { return "" }
    }

    # Check if there are items associated to the listbox.
    switch -- [llength $::ms::current($w,values)] {
        0   { return "" }
    }

    # Check if the widget is focussable or not.
    switch -- [::ms::Is_Focussable $w] {
        0   { return "" }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false { set address [list interp invokehidden {} $w] }
        true  { set address [list $w.listbox] }
    }

    # Check if the current 'preselected' index is not a selected index.
    if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
        # Deselect the current 'preselected' index by coloring it with the 'not selected' colors.
        {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,background) \
                                                                    -foreground $::ms::data($w,foreground);
    }

    # Set the new 'preselected' index.
    set ::ms::data($w,preselected_index) [{*}$address index @$x,$y]

    # Check if the 'preselected' index is not among the selected indexes.
    if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
        # Color the 'preselected' index with the 'preselected' colors.
        {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,preselectbackground) \
                                                                    -foreground $::ms::data($w,preselectforeground);

        # Remove the 'preselected' index active style.
        {*}$address configure -activestyle none
    } else {
        # Set the 'preselected' index active style.
        {*}$address configure -activestyle $::ms::current($w,activestyle)

        # Activate the 'preselected' index.
        {*}$address activate $::ms::data($w,preselected_index)
    }

    # Check if the widget is already in the hover state.
    switch -- [::ms::listbox::Pathname_Cmd $w instate [list hover]] {
        0   { ::ms::listbox::Pathname_Cmd $w state [list hover] }
    }

    return ""
}

##################################
##                              ##
##     KEYBOARD NAVIGATIONS     ##
##                              ##
##################################

## ArrowUp
#
# Manage the **ArrowUp** key event on a listbox widget that have the focus by moving
# the preselected index up by one element of the listbox.
#
# Note: This procedure was inspired by the listbox procedure 'ListboxUpDown'.
#       The procedure have been slighty modified to work with mustang.
#       All credits goes to the original author/s.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::listbox::ArrowUp { w } {
    # Check the widget's physical state.
    switch -- $::ms::current($w,state) {
        disabled { return "" }
    }

    # Check if there are items associated to the listbox.
    switch -- [llength $::ms::current($w,values)] {
        0   { return "" }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false { set address [list interp invokehidden {} $w] }
        true  { set address [list $w.listbox] }
    }

    # Set the previous index in relation to the current 'preselected' index.
    set previous [expr { $::ms::data($w,preselected_index)-1 }]

    # Check the scrollstopper ('disabled' or 'enabled').
    set size [{*}$address size]
    switch -- $::ms::scrollstopper {
        disabled {
            # If the previous index reaches '-1', cycle trough.
            if { $previous < 0 } {
                set previous [expr { $size-1 }]
            }
        }
        enabled {
            # If the previous index reaches '-1', stop the movement.
            if { $previous < 0 } {
                return ""
            }
        }
    }

    # If the current 'preselected' index is not currently selected, color it with the 'not selected' colors.
    if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
        {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,background) \
                                                                    -foreground $::ms::data($w,foreground);
    }

    # Set the new 'preselected' index.
    set ::ms::data($w,preselected_index) $previous

    # Check if the 'preselected' index is also a selected index.
    if { $::ms::data($w,preselected_index) in $::ms::data($w,selected_indexes) } {
        # Set the active style.
        {*}$address configure -activestyle $::ms::current($w,activestyle)

        # Activate the 'preselected' index.
        {*}$address activate $::ms::data($w,preselected_index)
    } else {
        # Color the 'preselected' index with the 'preselected' colors.
        {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,preselectbackground) \
                                                                    -foreground $::ms::data($w,preselectforeground);

        # Remove the active style.
        {*}$address configure -activestyle none
    }

    # Adjust the listbox viewport so that the 'preselected' index will be visible.
    {*}$address see $::ms::data($w,preselected_index)

    # Unset the temporary processed indexes list, if any.
    unset -nocomplain -- ::ms::temp(listbox,processed_indexes)

    return ""
}

## ArrowDown
#
# Manage the **ArrowDown** key event on a listbox widget that have the focus by moving
# the preselected index down by one element of the listbox.
#
# Note: This procedure was inspired by the listbox procedure 'ListboxUpDown'.
#       The procedure have been slighty modified to work with mustang.
#       All credits goes to the original author/s.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::listbox::ArrowDown { w } {
    # Check the widget's physical state.
    switch -- $::ms::current($w,state) {
        disabled { return "" }
    }

    # Check if there are items associated to the listbox.
    switch -- [llength $::ms::current($w,values)] {
        0   { return "" }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false { set address [list interp invokehidden {} $w] }
        true  { set address [list $w.listbox] }
    }

    # Set the next index in relation to the current 'preselected' index.
    set next [expr { $::ms::data($w,preselected_index)+1 }]

    # Check the scrollstopper ('disabled' or 'enabled').
    set size [{*}$address size]
    switch -- $::ms::scrollstopper {
        disabled {
            # If the next index reaches the listbox size, cycle trough.
            if { $next == $size } {
                set next 0
            }
        }
        enabled {
            # If the next index reaches the listbox size, stop the movement.
            if { $next == $size } {
                return ""
            }
        }
    }

    # If the current 'preselected' index is not currently selected, color it with the 'not selected' colors.
    if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
        {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,background) \
                                                                    -foreground $::ms::data($w,foreground);
    }

    # Set the new 'preselected' index.
    set ::ms::data($w,preselected_index) $next

    # Check if the 'preselected' index is also a selected index or not.
    if { $::ms::data($w,preselected_index) in $::ms::data($w,selected_indexes) } {
        # Set the active style.
        {*}$address configure -activestyle $::ms::current($w,activestyle)

        # Activate the 'preselected' index.
        {*}$address activate $::ms::data($w,preselected_index)
    } else {
        # Color the 'preselected' index with the 'preselected' colors.
        {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,preselectbackground) \
                                                                    -foreground $::ms::data($w,preselectforeground);

        # Remove the active style.
        {*}$address configure -activestyle none
    }

    # Adjust the listbox viewport so that the 'preselected' index will be visible.
    {*}$address see $::ms::data($w,preselected_index)

    # Unset the temporary processed indexes list, if any.
    unset -nocomplain -- ::ms::temp(listbox,processed_indexes)

    return ""
}

## ArrowLeft
#
# Manage the **ArrowLeft** key event on a listbox widget that have the focus.
# If the widget is scrollable and it's horizontal scrollbar is active, it scrolls the listbox
# horizontally by one unit towards the left.
#
# If the widget is not scrollable but an horizontal scrollbar was attached to it by the developer,
# it scrolls the listbox horizontally by one unit towards the left.
#
# Otherwise, it search for the innermost scrollable parent with an active horizontal scrollbar
# and scrolls that scrollbar by one unit towards the left. If no parents are found that meets
# the requirements, nothing will happen.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::listbox::ArrowLeft { w } {
    # Check the widget's physical state.
    switch -- $::ms::current($w,state) {
        disabled { return "" }
    }

    # Check if there are items associated to the listbox.
    switch -- [llength $::ms::current($w,values)] {
        0   { return "" }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false {
            # Check if the simple listbox is linked to an horizontal scrollbar.
            switch -- $::ms::current($w,xscrollcommand) {
                ""      { ::ms::Scroll_Parent_X $w -1 units }
                default { interp invokehidden {} $w xview scroll -1 units }
            }
        }
        true {
            # Check if the widget's horizontal scrollbar is active or not.
            switch -- $::ms::data($w,scrollx) {
                off { ::ms::Scroll_Parent_X $w -1 units }
                on  { $w.listbox xview scroll  -1 units }
            }
        }
    }

    # Unset the temporary processed indexes list, if any.
    unset -nocomplain -- ::ms::temp(listbox,processed_indexes)

    return ""
}

## ArrowRight
#
# Manage the **ArrowRight** key event on a listbox widget that have the focus.
# If the widget is scrollable and it's horizontal scrollbar is active, it scrolls the listbox
# horizontally by one unit towards the right.
#
# If the widget is not scrollable but an horizontal scrollbar was attached to it by the developer,
# it scrolls the listbox horizontally by one unit towards the right.
#
# Otherwise, it search for the innermost scrollable parent with an active horizontal scrollbar
# and scrolls that scrollbar by one unit towards the right. If no parents are found that meets
# the requirements, nothing will happen.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::listbox::ArrowRight { w } {
    # Check the widget's physical state.
    switch -- $::ms::current($w,state) {
        disabled { return "" }
    }

    # Check if there are items associated to the listbox.
    switch -- [llength $::ms::current($w,values)] {
        0   { return "" }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false {
            # Check if the simple listbox is linked to an horizontal scrollbar.
            switch -- $::ms::current($w,xscrollcommand) {
                ""      { ::ms::Scroll_Parent_X $w +1 units }
                default { interp invokehidden {} $w xview scroll +1 units }
            }
        }
        true {
            # Check if the widget's horizontal scrollbar is active or not.
            switch -- $::ms::data($w,scrollx) {
                off { ::ms::Scroll_Parent_X $w +1 units }
                on  { $w.listbox xview scroll  +1 units }
            }
        }
    }

    # Unset the temporary processed indexes list, if any.
    unset -nocomplain -- ::ms::temp(listbox,processed_indexes)

    return ""
}

## Home
#
# Manage the **Home** key event on a listbox widget that have the focus by moving
# the preselected index to the very first item of the listbox.
#
# Note: This procedure was inspired by the listbox binding <Control-Home>.
#       The procedure have been slighty modified to work with mustang.
#       All credits goes to the original author/s.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::listbox::Home { w } {
    # Check the widget's physical state.
    switch -- $::ms::current($w,state) {
        disabled { return "" }
    }

    # Check if there are items associated to the listbox.
    switch -- [llength $::ms::current($w,values)] {
        0   { return "" }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false { set address [list interp invokehidden {} $w] }
        true  { set address [list $w.listbox] }
    }

    # If the current 'preselected' index is not currently selected, color it with the 'not selected' colors.
    if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
        {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,background) \
                                                                    -foreground $::ms::data($w,foreground);
    }

    # Set the new 'preselected' index.
    set ::ms::data($w,preselected_index) 0

    # If the 'preselected' index is not a selected index, color it with the 'preselected' colors.
    if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
        {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,preselectbackground) \
                                                                    -foreground $::ms::data($w,preselectforeground);

        # Remove the active style.
        {*}$address configure -activestyle none
    } else {
        # Set the active style.
        {*}$address configure -activestyle $::ms::current($w,activestyle)

        # Activate the 'preselected' index.
        {*}$address activate $::ms::data($w,preselected_index)
    }

    # Adjust the listbox viewport so that the 'preselected' index will be visible.
    {*}$address see $::ms::data($w,preselected_index)

    # Unset the temporary processed indexes list, if any.
    unset -nocomplain -- ::ms::temp(listbox,processed_indexes)

    return ""
}

## End
#
# Manage the **End** key event on a listbox widget that have the focus by moving
# the preselected index to the very last item of the listbox.
#
# Note: This procedure was inspired by the listbox binding <Control-End>.
#       The procedure have been slighty modified to work with mustang.
#       All credits goes to the original author/s.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::listbox::End { w } {
    # Check the widget's physical state.
    switch -- $::ms::current($w,state) {
        disabled { return "" }
    }

    # Check if there are items associated to the listbox.
    switch -- [llength $::ms::current($w,values)] {
        0   { return "" }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false { set address [list interp invokehidden {} $w] }
        true  { set address [list $w.listbox] }
    }

    # If the current 'preselected' index is not currently selected, color it with the 'not selected' colors.
    if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
        {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,background) \
                                                                    -foreground $::ms::data($w,foreground);
    }

    # Set the new 'preselected' index.
    set ::ms::data($w,preselected_index) [expr { [{*}$address size]-1 }]

    # If the 'preselected' index is not a selected index, color it with the 'preselected' colors.
    if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
        {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,preselectbackground) \
                                                                    -foreground $::ms::data($w,preselectforeground);

        # Remove the active style.
        {*}$address configure -activestyle none
    } else {
        # Set the active style.
        {*}$address configure -activestyle $::ms::current($w,activestyle)

        # Activate the 'preselected' index.
        {*}$address activate $::ms::data($w,preselected_index)
    }

    # Adjust the listbox viewport so that the 'preselected' index will be visible.
    {*}$address see $::ms::data($w,preselected_index)

    # Unset the temporary processed indexes list, if any.
    unset -nocomplain -- ::ms::temp(listbox,processed_indexes)

    return ""
}

## PageUp
#
# Manage the **PageUp** key event on a listbox widget that have the focus.
# If the widget is scrollable and it's vertical scrollbar is active, it scrolls the listbox
# vertically by one page towards the top.
#
# If the widget is not scrollable but a vertical scrollbar was attached to it by the developer,
# it scrolls the listbox vertically by one page towards the top.
#
# Otherwise, it search for the innermost scrollable parent with an active vertical scrollbar
# and scrolls that scrollbar by one page towards the top. If no parents are found that meets
# the requirements, nothing will happen.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::listbox::PageUp { w } {
    # Check the widget's physical state.
    switch -- $::ms::current($w,state) {
        disabled { return "" }
    }

    # Check if there are items associated to the listbox.
    switch -- [llength $::ms::current($w,values)] {
        0   { return "" }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false {
            # Check if the simple listbox is linked to a vertical scrollbar.
            switch -- $::ms::current($w,yscrollcommand) {
                ""      { ::ms::Scroll_Parent_Y $w -1 pages }
                default {
                    # If the current 'preselected' index is not currently selected, color it with the 'not selected' colors.
                    if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
                        {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,background) \
                                                                                    -foreground $::ms::data($w,foreground);
                    }

                    # Scroll one page up.
                    interp invokehidden {} $w yview scroll -1 pages

                    # Get the first visible listbox index.
                    set index [interp invokehidden {} $w nearest 0]

                    # Set the new 'preselected' index.
                    set ::ms::data($w,preselected_index) $index

                    # Color the 'preselected' index with the 'preselected' colors.
                    interp invokehidden {} $w itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,preselectbackground) \
                                                                                              -foreground $::ms::data($w,preselectforeground);
                }
            }
        }
        true {
            # Check if the widget's vertical scrollbar is active or not.
            switch -- $::ms::data($w,scrolly) {
                off { ::ms::Scroll_Parent_Y $w -1 pages }
                on  {
                    # If the current 'preselected' index is not currently selected, color it with the 'not selected' colors.
                    if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
                        {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,background) \
                                                                                    -foreground $::ms::data($w,foreground);
                    }

                    # Scroll one page up.
                    $w.listbox yview scroll -1 pages

                    # Get the first visible listbox index.
                    set index [$w.listbox nearest 0]

                    # Set the new 'preselected' index.
                    set ::ms::data($w,preselected_index) $index

                    # Color the 'preselected' index with the 'preselected' colors.
                    $w.listbox itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,preselectbackground) \
                                                                               -foreground $::ms::data($w,preselectforeground);
                }
            }
        }
    }

    # Unset the temporary processed indexes list, if any.
    unset -nocomplain -- ::ms::temp(listbox,processed_indexes)

    return ""
}

## PageDown
#
# Manage the **PageDown** key event on a listbox widget that have the focus.
# If the widget is scrollable and it's vertical scrollbar is active, it scrolls the listbox
# vertically by one page towards the bottom.
#
# If the widget is not scrollable but a vertical scrollbar was attached to it by the developer,
# it scrolls the listbox vertically by one page towards the bottom.
#
# Otherwise, it search for the innermost scrollable parent with an active vertical scrollbar
# and scrolls that scrollbar by one page towards the bottom. If no parents are found that meets
# the requirements, nothing will happen.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::listbox::PageDown { w } {
    # Check the widget's physical state.
    switch -- $::ms::current($w,state) {
        disabled { return "" }
    }

    # Check if there are items associated to the listbox.
    switch -- [llength $::ms::current($w,values)] {
        0   { return "" }
    }

    update idletasks

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false {
            # Check if the simple listbox is linked to a vertical scrollbar.
            switch -- $::ms::current($w,yscrollcommand) {
                ""      { ::ms::Scroll_Parent_Y $w +1 pages }
                default {
                    # If the current 'preselected' index is not currently selected, color it with the 'not selected' colors.
                    if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
                        {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,background) \
                                                                                    -foreground $::ms::data($w,foreground);
                    }

                    # Scroll one page down.
                    interp invokehidden {} $w yview scroll +1 pages

                    # Get the last visible listbox index.
                    set index [interp invokehidden {} $w nearest [_winfo height $w]]

                    # Set the new 'preselected' index.
                    set ::ms::data($w,preselected_index) $index

                    # Color the 'preselected' index with the 'preselected' colors.
                    interp invokehidden {} $w itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,preselectbackground) \
                                                                                              -foreground $::ms::data($w,preselectforeground);
                }
            }
        }
        true {
            # Check if the widget's vertical scrollbar is active or not.
            switch -- $::ms::data($w,scrolly) {
                off { ::ms::Scroll_Parent_Y $w +1 pages }
                on  {
                    # If the current 'preselected' index is not currently selected, color it with the 'not selected' colors.
                    if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
                        {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,background) \
                                                                                    -foreground $::ms::data($w,foreground);
                    }

                    # Scroll one page down.
                    $w.listbox yview scroll +1 pages

                    # Get the last visible listbox index.
                    set index [$w.listbox nearest [_winfo height $w]]

                    # Set the new 'preselected' index.
                    set ::ms::data($w,preselected_index) $index

                    # Color the 'preselected' index with the 'preselected' colors.
                    $w.listbox itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,preselectbackground) \
                                                                               -foreground $::ms::data($w,preselectforeground);
                }
            }
        }
    }

    # Unset the temporary processed indexes list, if any.
    unset -nocomplain -- ::ms::temp(listbox,processed_indexes)

    return ""
}

## PageLeft
#
# Manage the **PageLeft** key event on a listbox widget that have the focus.
# If the widget is scrollable and it's horizontal scrollbar is active, it scrolls the listbox
# horizontally by one page towards the left.
#
# If the widget is not scrollable but an horizontal scrollbar was attached to it by the developer,
# it scrolls the listbox horizontally by one page towards the left.
#
# Otherwise, it search for the innermost scrollable parent with an active horizontal scrollbar
# and scrolls that scrollbar by one page towards the left. If no parents are found that meets
# the requirements, nothing will happen.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::listbox::PageLeft { w } {
    # Check the widget's physical state.
    switch -- $::ms::current($w,state) {
        disabled { return "" }
    }

    # Check if there are items associated to the listbox.
    switch -- [llength $::ms::current($w,values)] {
        0   { return "" }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false {
            # Check if the simple listbox is linked to an horizontal scrollbar.
            switch -- $::ms::current($w,xscrollcommand) {
                ""      { ::ms::Scroll_Parent_X $w -1 pages }
                default { interp invokehidden {} $w xview scroll -1 pages }
            }
        }
        true {
            # Check if the widget's horizontal scrollbar is active or not.
            switch -- $::ms::data($w,scrollx) {
                off { ::ms::Scroll_Parent_X $w -1 pages }
                on  { $w.listbox xview scroll  -1 pages }
            }
        }
    }

    # Unset the temporary processed indexes list, if any.
    unset -nocomplain -- ::ms::temp(listbox,processed_indexes)

    return ""
}

## PageRight
#
# Manage the **PageRight** key event on a listbox widget that have the focus.
# If the widget is scrollable and it's horizontal scrollbar is active, it scrolls the listbox
# horizontally by one page towards the right.
#
# If the widget is not scrollable but an horizontal scrollbar was attached to it by the developer,
# it scrolls the listbox horizontally by one page towards the right.
#
# Otherwise, it search for the innermost scrollable parent with an active horizontal scrollbar
# and scrolls that scrollbar by one page towards the right. If no parents are found that meets
# the requirements, nothing will happen.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::listbox::PageRight { w } {
    # Check the widget's physical state.
    switch -- $::ms::current($w,state) {
        disabled { return "" }
    }

    # Check if there are items associated to the listbox.
    switch -- [llength $::ms::current($w,values)] {
        0   { return "" }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false {
            # Check if the simple listbox is linked to an horizontal scrollbar.
            switch -- $::ms::current($w,xscrollcommand) {
                ""      { ::ms::Scroll_Parent_X $w +1 pages }
                default { interp invokehidden {} $w xview scroll +1 pages }
            }
        }
        true {
            # Check if the widget's horizontal scrollbar is active or not.
            switch -- $::ms::data($w,scrollx) {
                off { ::ms::Scroll_Parent_X $w +1 pages }
                on  { $w.listbox xview scroll  +1 pages }
            }
        }
    }

    # Unset the temporary processed indexes list, if any.
    unset -nocomplain -- ::ms::temp(listbox,processed_indexes)

    return ""
}

#################################
##                             ##
##     KEYBOARD SELECTIONS     ##
##                             ##
#################################

## Escape
#
# Manage the **Escape** event on a listbox widget that has the focus by positioning the
# preselected index upon the last selected one.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::listbox::Escape { w } {
    # Check the widget's physical state.
    switch -- $::ms::current($w,state) {
        disabled { return "" }
    }

    # Check if there are items associated to the listbox.
    switch -- [llength $::ms::current($w,values)] {
        0   { return "" }
    }

    # Check if the widget is focussable or not.
    switch -- [::ms::Is_Focussable $w] {
        0   { return "" }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false { set address [list interp invokehidden {} $w] }
        true  { set address [list $w.listbox] }
    }

    # Check if the 'preselected' index is not selected.
    if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
        # Deselect the current 'preselected' index by coloring it with the 'not selected' colors.
        {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,background) \
                                                                    -foreground $::ms::data($w,foreground);

        # Set the new 'preselected' index as the last selected index.
        set ::ms::data($w,preselected_index) [lindex $::ms::data($w,selected_indexes) end]

        # Set the active style.
        {*}$address configure -activestyle $::ms::current($w,activestyle)

        # Activate the 'preselected' index.
        {*}$address activate $::ms::data($w,preselected_index)

        # Adjust the listbox viewport so that the 'preselected' index will be visible.
        {*}$address see $::ms::data($w,preselected_index)
    }

    # Unset the temporary processed indexes list, if any.
    unset -nocomplain -- ::ms::temp(listbox,processed_indexes)

    return ""
}

## Return
#
# Manage the **Return**, **KP_Enter** and **space** key on a listbox widget that has the focus by
# selecting or deselecting the current preselected index depending on its selection state.
# Its exact behavior depends on the selection mode currently in effect for the widget.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::listbox::Return { w } {
    # Check the widget's physical state.
    switch -- $::ms::current($w,state) {
        disabled { return "" }
    }

    # Check if there are items associated to the listbox.
    switch -- [llength $::ms::current($w,values)] {
        0   { return "" }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false { set address [list interp invokehidden {} $w] }
        true  { set address [list $w.listbox] }
    }

    # Check the 'selectmode'.
    switch -- $::ms::current($w,selectmode) {
        single {
            # Check if the 'preselected' index is not selected.
            if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
                # Get the current 'anchor' index.
                set anchor [{*}$address index anchor]

                # Deselect the current 'anchor' index by coloring it with the 'not selected' colors.
                {*}$address itemconfigure $anchor -background $::ms::data($w,background) \
                                                  -foreground $::ms::data($w,foreground);

                # Select the 'preselected' index by coloring it with the 'selected' colors.
                {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,selectbackground) \
                                                                            -foreground $::ms::data($w,selectforeground);

                # Update the selected indexes list.
                set ::ms::data($w,selected_indexes) [list $::ms::data($w,preselected_index)]

                # Set the new 'anchor' index.
                {*}$address selection anchor $::ms::data($w,preselected_index)

                # Set the active style.
                {*}$address configure -activestyle $::ms::current($w,activestyle)

                # Activate the 'preselected' index.
                {*}$address activate $::ms::data($w,preselected_index)

                # Fire up the selection event.
                event generate $::ms::addr($w,widget) <<ListboxSelect>>
            }
        }
        multiple {
            # Check if the 'preselected' index is selected or not.
            set index [lsearch -exact $::ms::data($w,selected_indexes) $::ms::data($w,preselected_index)]
            switch -- $index {
                -1  {
                    ##########################################
                    ##                                      ##
                    ##     SELECT THE PRESELECTED INDEX     ##
                    ##                                      ##
                    ##########################################

                    # Select the 'preselected' index by coloring it with the 'selected' colors.
                    {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,selectbackground) \
                                                                                -foreground $::ms::data($w,selectforeground);

                    # Update the selected indexes list.
                    lappend ::ms::data($w,selected_indexes) $::ms::data($w,preselected_index)

                    # Set the new 'anchor' index.
                    {*}$address selection anchor $::ms::data($w,preselected_index)

                    # Set the active style.
                    {*}$address configure -activestyle $::ms::current($w,activestyle)

                    # Activate the 'preselected' index.
                    {*}$address activate $::ms::data($w,preselected_index)

                    # Fire up the selection event.
                    event generate $::ms::addr($w,widget) <<ListboxSelect>>
                }
                default {
                    # Check if there is only one selected index.
                    switch -- [llength $::ms::data($w,selected_indexes)] {
                        1   {
                            ########################
                            ##                    ##
                            ##     DO NOTHING     ##
                            ##                    ##
                            ########################

                            # Safeguard.
                            # Set the 'anchor' index.
                            {*}$address selection anchor $::ms::data($w,preselected_index)

                            # Safeguard.
                            # Set the active style.
                            {*}$address configure -activestyle $::ms::current($w,activestyle)

                            # Safeguard.
                            # Activate the 'preselected' index.
                            {*}$address activate $::ms::data($w,preselected_index)
                        }
                        default {
                            ############################################
                            ##                                        ##
                            ##     DESELECT THE PRESELECTED INDEX     ##
                            ##                                        ##
                            ############################################

                            # Select the 'preselected' index by coloring it with the 'selected' colors.
                            {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,preselectbackground) \
                                                                                        -foreground $::ms::data($w,preselectforeground);

                            # Update the selected indexes list.
                            set ::ms::data($w,selected_indexes) [lremove $::ms::data($w,selected_indexes) $index]

                            # Set the new 'anchor' index.
                            {*}$address selection anchor [lindex $::ms::data($w,selected_indexes) end]

                            # Remove the active style.
                            {*}$address configure -activestyle none

                            # Fire up the selection event.
                            event generate $::ms::addr($w,widget) <<ListboxSelect>>
                        }
                    }
                }
            }
        }
    }

    # Unset the temporary processed indexes list, if any.
    unset -nocomplain -- ::ms::temp(listbox,processed_indexes)

    return ""
}

## Shift_ArrowUp
#
# Manage the **Shift-ArrowUp** key event on a listbox widget that has the focus by selecting or
# deselecting the index just before the current one (depending on the index selection state).
# Its exact behavior depends on the selection mode currently in effect for the widget.
#
# Where:
#
# w        Should be the widget's real address involved.
#
# amount   Optional, should be a positive integer that specifies the amount of the movement (in rows).
#          If not provided default to **1**.
#
# It doesn't return anything.
proc ::ms::listbox::Shift_ArrowUp { w { amount 1 } } {
    # Check the widget's physical state.
    switch -- $::ms::current($w,state) {
        disabled { return "" }
    }

    # Check if there are items associated to the listbox.
    switch -- [llength $::ms::current($w,values)] {
        0   { return "" }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false { set address [list interp invokehidden {} $w] }
        true  { set address [list $w.listbox] }
    }

    # If the current 'preselected' index is not currently selected, color it with the 'not selected' colors.
    if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
        {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,background) \
                                                                    -foreground $::ms::data($w,foreground);
    }

    # Get the 'anchor' index.
    set anchor [{*}$address index anchor]

    # Check if exists the processed indexes list.
    switch -- [info exists ::ms::temp(listbox,processed_indexes)] {
        0   { set ::ms::temp(listbox,processed_indexes) [list $anchor] }
    }

    # Get the 'last' index processed.
    set last [lindex $::ms::temp(listbox,processed_indexes) end]

    # Get the next index to be selected/deselected.
    # If it reaches the listbox first index, stop the movement.
    set size [{*}$address size]
    set next [expr { [lindex $::ms::temp(listbox,processed_indexes) end]-1 }]
    if { $next < 0 } {
        return ""
    }

    # Check the 'selectmode'.
    switch -- $::ms::current($w,selectmode) {
        single {
            # Deselect the current 'anchor' index by coloring it with the 'not selected' colors.
            {*}$address itemconfigure $anchor -background $::ms::data($w,background) \
                                              -foreground $::ms::data($w,foreground);

            # Select the 'next' index by coloring it with the 'selected' colors.
            {*}$address itemconfigure $next -background $::ms::data($w,selectbackground) \
                                            -foreground $::ms::data($w,selectforeground);

            # Update the selected indexes list.
            set ::ms::data($w,selected_indexes) [list $next]

            # Set the new 'preselected' index.
            set ::ms::data($w,preselected_index) $next

            # Set the new 'anchor' index.
            {*}$address selection anchor $::ms::data($w,preselected_index)

            # Set the active style.
            {*}$address configure -activestyle $::ms::current($w,activestyle)

            # Activate the 'preselected' index.
            {*}$address activate $::ms::data($w,preselected_index)

            # Update the processed indexes list.
            lappend ::ms::temp(listbox,processed_indexes) $::ms::data($w,preselected_index)
        }
        multiple {
            # Check the 'next' index relative to the 'anchor' index.
            if { $next >= $anchor } {
                # Check if 'last' is a selected index or not.
                set i [lsearch -exact $::ms::data($w,selected_indexes) $last]
                switch -- $i {
                    -1  {
                        ###################################
                        ##                               ##
                        ##     SELECT THE LAST INDEX     ##
                        ##                               ##
                        ###################################

                        # Select 'last' by coloring it with the 'selected' colors.
                        {*}$address itemconfigure $last -background $::ms::data($w,selectbackground) \
                                                        -foreground $::ms::data($w,selectforeground);

                        # Update the selected indexes list.
                        lappend ::ms::data($w,selected_indexes) $last
                    }
                    default {
                        #####################################
                        ##                                 ##
                        ##     DESELECT THE LAST INDEX     ##
                        ##                                 ##
                        #####################################

                        # Deselect 'last' by coloring it with the 'not selected' colors.
                        {*}$address itemconfigure $last -background $::ms::data($w,background) \
                                                        -foreground $::ms::data($w,foreground);

                        # Update the selected indexes list.
                        set ::ms::data($w,selected_indexes) [lremove $::ms::data($w,selected_indexes) $i]
                    }
                }

                # Update the processed indexes list.
                set ::ms::temp(listbox,processed_indexes) [lremove $::ms::temp(listbox,processed_indexes) end]
            } else {
                # Check if 'next' is a selected index or not.
                set i [lsearch -exact $::ms::data($w,selected_indexes) $next]
                switch -- $i {
                    -1  {
                        ###################################
                        ##                               ##
                        ##     SELECT THE NEXT INDEX     ##
                        ##                               ##
                        ###################################

                        # Select 'next' by coloring it with the 'selected' colors.
                        {*}$address itemconfigure $next -background $::ms::data($w,selectbackground) \
                                                        -foreground $::ms::data($w,selectforeground);

                        # Update the selected indexes list.
                        lappend ::ms::data($w,selected_indexes) $next
                    }
                    default {
                        #####################################
                        ##                                 ##
                        ##     DESELECT THE NEXT INDEX     ##
                        ##                                 ##
                        #####################################

                        # Deselect 'next' by coloring it with the 'not selected' colors.
                        {*}$address itemconfigure $next -background $::ms::data($w,background) \
                                                        -foreground $::ms::data($w,foreground);

                        # Update the selected indexes list.
                        set ::ms::data($w,selected_indexes) [lremove $::ms::data($w,selected_indexes) $i]
                    }
                }

                # Update the processed indexes list.
                lappend ::ms::temp(listbox,processed_indexes) $next
            }

            # Set the new 'preselected' index.
            set ::ms::data($w,preselected_index) $next

            # Check if the new 'preselected' index is a selected index.
            if { $::ms::data($w,preselected_index) in $::ms::data($w,selected_indexes) } {
                # Set the active style.
                {*}$address configure -activestyle $::ms::current($w,activestyle)

                # Activate the 'preselected' index.
                {*}$address activate $::ms::data($w,preselected_index)
            } else {
                # Color the new 'preselected' index with the 'preselected' colors.
                {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,preselectbackground) \
                                                                            -foreground $::ms::data($w,preselectforeground);

                # Set the active style.
                {*}$address configure -activestyle none
            }
        }
    }

    # Adjust the listbox viewport so that the 'preselected' index will be visible.
    {*}$address see $::ms::data($w,preselected_index)

    # Fire up the selection event.
    event generate $::ms::addr($w,widget) <<ListboxSelect>>

    return ""
}

## Shift_ArrowDown
#
# Manage the **Shift-ArrowDown** key event on a listbox widget that has the focus by selecting or
# deselecting the index just after the current one (depending on the index selection state).
# Its exact behavior depends on the selection mode currently in effect for the widget.
#
# Where:
#
# w        Should be the widget's real address involved.
#
# amount   Optional, should be a positive integer that specifies the amount of the movement (in rows).
#          If not provided default to **1**.
#
# It doesn't return anything.
proc ::ms::listbox::Shift_ArrowDown { w { amount 1 } } {
    # Check the widget's physical state.
    switch -- $::ms::current($w,state) {
        disabled { return "" }
    }

    # Check if there are items associated to the listbox.
    switch -- [llength $::ms::current($w,values)] {
        0   { return "" }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false { set address [list interp invokehidden {} $w] }
        true  { set address [list $w.listbox] }
    }

    # If the current 'preselected' index is not currently selected, color it with the 'not selected' colors.
    if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
        {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,background) \
                                                                    -foreground $::ms::data($w,foreground);
    }

    # Get the 'anchor' index.
    set anchor [{*}$address index anchor]

    # Check if exists the processed indexes list.
    switch -- [info exists ::ms::temp(listbox,processed_indexes)] {
        0   { set ::ms::temp(listbox,processed_indexes) [list $anchor] }
    }

    # Get the 'last' index processed.
    set last [lindex $::ms::temp(listbox,processed_indexes) end]

    # Get the next index to be selected/deselected.
    # If it reaches the listbox last index, stop the movement.
    set size [{*}$address size]
    set next [expr { $last+1 }]
    if { $next == $size } {
        return ""
    }

    # Check the 'selectmode'.
    switch -- $::ms::current($w,selectmode) {
        single {
            # Deselect the current 'anchor' index by coloring it with the 'not selected' colors.
            {*}$address itemconfigure $anchor -background $::ms::data($w,background) \
                                              -foreground $::ms::data($w,foreground);

            # Select the 'next' index by coloring it with the 'selected' colors.
            {*}$address itemconfigure $next -background $::ms::data($w,selectbackground) \
                                            -foreground $::ms::data($w,selectforeground);

            # Update the selected indexes list.
            set ::ms::data($w,selected_indexes) [list $next]

            # Set the new 'preselected' index.
            set ::ms::data($w,preselected_index) $next

            # Set the new 'anchor' index.
            {*}$address selection anchor $::ms::data($w,preselected_index)

            # Set the active style.
            {*}$address configure -activestyle $::ms::current($w,activestyle)

            # Activate the 'preselected' index.
            {*}$address activate $::ms::data($w,preselected_index)

            # Update the processed indexes list.
            lappend ::ms::temp(listbox,processed_indexes) $::ms::data($w,preselected_index)
        }
        multiple {
            # Check the 'next' index relative to the 'anchor' index.
            if { $next <= $anchor } {
                # Check if 'last' is a selected index or not.
                set i [lsearch -exact $::ms::data($w,selected_indexes) $last]
                switch -- $i {
                    -1  {
                        ###################################
                        ##                               ##
                        ##     SELECT THE LAST INDEX     ##
                        ##                               ##
                        ###################################

                        # Select 'last' by coloring it with the 'selected' colors.
                        {*}$address itemconfigure $last -background $::ms::data($w,selectbackground) \
                                                        -foreground $::ms::data($w,selectforeground);

                        # Update the selected indexes list.
                        lappend ::ms::data($w,selected_indexes) $last
                    }
                    default {
                        #####################################
                        ##                                 ##
                        ##     DESELECT THE LAST INDEX     ##
                        ##                                 ##
                        #####################################

                        # Deselect 'last' by coloring it with the 'not selected' colors.
                        {*}$address itemconfigure $last -background $::ms::data($w,background) \
                                                        -foreground $::ms::data($w,foreground);

                        # Update the selected indexes list.
                        set ::ms::data($w,selected_indexes) [lremove $::ms::data($w,selected_indexes) $i]
                    }
                }

                # Update processed indexes list.
                set ::ms::temp(listbox,processed_indexes) [lremove $::ms::temp(listbox,processed_indexes) end]
            } else {
                # Check if 'next' is a selected index or not.
                set i [lsearch -exact $::ms::data($w,selected_indexes) $next]
                switch -- $i {
                    -1  {
                        ###################################
                        ##                               ##
                        ##     SELECT THE NEXT INDEX     ##
                        ##                               ##
                        ###################################

                        # Select 'next' by coloring it with the 'selected' colors.
                        {*}$address itemconfigure $next -background $::ms::data($w,selectbackground) \
                                                        -foreground $::ms::data($w,selectforeground);

                        # Update the selected indexes list.
                        lappend ::ms::data($w,selected_indexes) $next
                    }
                    default {
                        #####################################
                        ##                                 ##
                        ##     DESELECT THE NEXT INDEX     ##
                        ##                                 ##
                        #####################################

                        # Deselect 'next' by coloring it with the 'not selected' colors.
                        {*}$address itemconfigure $next -background $::ms::data($w,background) \
                                                        -foreground $::ms::data($w,foreground);

                        # Update the selected indexes list.
                        set ::ms::data($w,selected_indexes) [lremove $::ms::data($w,selected_indexes) $i]
                    }
                }

                # Update processed indexes list.
                lappend ::ms::temp(listbox,processed_indexes) $next
            }

            # Set the new 'preselected' index.
            set ::ms::data($w,preselected_index) $next

            # Check if the new 'preselected' index is a selected index.
            if { $::ms::data($w,preselected_index) in $::ms::data($w,selected_indexes) } {
                # Set the active style.
                {*}$address configure -activestyle $::ms::current($w,activestyle)

                # Activate the 'preselected' index.
                {*}$address activate $::ms::data($w,preselected_index)
            } else {
                # Color the new 'preselected' index with the 'preselected' colors.
                {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,preselectbackground) \
                                                                            -foreground $::ms::data($w,preselectforeground);

                # Set the active style.
                {*}$address configure -activestyle none
            }
        }
    }

    # Adjust the listbox viewport so that the 'preselected' index will be visible.
    {*}$address see $::ms::data($w,preselected_index)

    # Fire up the selection event.
    event generate $::ms::addr($w,widget) <<ListboxSelect>>

    return ""
}

## Shift_Home
#
# Manage the **Shift-Home** key event on a listbox widget that has the focus by selecting every
# index from the current 'anchor' index towards the very first index of the listbox.
# Its exact behavior depends on the selection mode currently in effect for the widget.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::listbox::Shift_Home { w } {
    # Check the widget's physical state.
    switch -- $::ms::current($w,state) {
        disabled { return "" }
    }

    # Check if there are items associated to the listbox.
    switch -- [llength $::ms::current($w,values)] {
        0   { return "" }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false { set address [list interp invokehidden {} $w] }
        true  { set address [list $w.listbox] }
    }

    # If the current 'preselected' index is not currently selected, color it with the 'not selected' colors.
    if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
        {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,background) \
                                                                    -foreground $::ms::data($w,foreground);
    }

    # Get the 'anchor' index.
    set anchor [{*}$address index anchor]

    # Check the 'selectmode'.
    switch -- $::ms::current($w,selectmode) {
        single {
            # Deselect the current 'anchor' index by coloring it with the 'not selected' colors.
            {*}$address itemconfigure $anchor -background $::ms::data($w,background) \
                                              -foreground $::ms::data($w,foreground);

            # Select the 'first' index by coloring it with the 'selected' colors.
            {*}$address itemconfigure 0 -background $::ms::data($w,selectbackground) \
                                        -foreground $::ms::data($w,selectforeground);

            # Update the selected indexes list.
            set ::ms::data($w,selected_indexes) [list 0]

            # Set the new 'anchor' index.
            {*}$address selection anchor 0
        }
        multiple {
            # Deselect every listbox index by coloring them with the 'not selected' colors.
            set index 0
            while { $index < [{*}$address size] } {
                {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                 -foreground $::ms::data($w,foreground);

                incr index
            }

            # Reset the selected indexes list.
            set ::ms::data($w,selected_indexes) [list ]

            # Select every index from the 'anchor' to the first listbox index by coloring them with the 'selected' colors.
            set index $anchor
            while { $index >= 0 } {
                {*}$address itemconfigure $index -background $::ms::data($w,selectbackground) \
                                                 -foreground $::ms::data($w,selectforeground);

                # Update the selected indexes list.
                lappend ::ms::data($w,selected_indexes) $index

                incr index -1
            }
        }
    }

    # Set the new 'preselected' index.
    set ::ms::data($w,preselected_index) 0

    # Set the active style.
    {*}$address configure -activestyle $::ms::current($w,activestyle)

    # Activate the 'preselected' index.
    {*}$address activate $::ms::data($w,preselected_index)

    # Adjust the listbox viewport so that the 'preselected' index will be visible.
    {*}$address see $::ms::data($w,preselected_index)

    # Fire up the selection event.
    event generate $::ms::addr($w,widget) <<ListboxSelect>>

    # Unset the temporary processed indexes list, if any.
    unset -nocomplain -- ::ms::temp(listbox,processed_indexes)

    return ""
}

## Shift_End
#
# Manage the **Shift-End** key event on a listbox widget that has the focus by selecting every
# index from the current 'anchor' index towards the very last index of the listbox.
# Its exact behavior depends on the selection mode currently in effect for the widget.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::listbox::Shift_End { w } {
    # Check the widget's physical state.
    switch -- $::ms::current($w,state) {
        disabled { return "" }
    }

    # Check if there are items associated to the listbox.
    switch -- [llength $::ms::current($w,values)] {
        0   { return "" }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false { set address [list interp invokehidden {} $w] }
        true  { set address [list $w.listbox] }
    }

    # If the current 'preselected' index is not currently selected, color it with the 'not selected' colors.
    if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
        {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,background) \
                                                                    -foreground $::ms::data($w,foreground);
    }

    # Get the last listbox index.
    set size [{*}$address size]
    set last [expr { $size-1 }]

    # Get the 'anchor' index.
    set anchor [{*}$address index anchor]

    # Check the 'selectmode'.
    switch -- $::ms::current($w,selectmode) {
        single {
            # Deselect the current 'anchor' index by coloring it with the 'not selected' colors.
            {*}$address itemconfigure $anchor -background $::ms::data($w,background) \
                                              -foreground $::ms::data($w,foreground);

            # Select the 'last' index by coloring it with the 'selected' colors.
            {*}$address itemconfigure $last -background $::ms::data($w,selectbackground) \
                                            -foreground $::ms::data($w,selectforeground);

            # Update the selected indexes list.
            set ::ms::data($w,selected_indexes) [list $last]

            # Set the new 'anchor' index.
            {*}$address selection anchor $last
        }
        multiple {
            # Deselect every listbox index by coloring them with the 'not selected' colors.
            set index 0
            while { $index < $size } {
                {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                 -foreground $::ms::data($w,foreground);

                incr index
            }

            # Reset the selected indexes list.
            set ::ms::data($w,selected_indexes) [list ]

            # Select every index from the 'anchor' index to the very last listbox index
            # by coloring them with the 'selected' colors.
            set index $anchor
            while { $index < $size } {
                {*}$address itemconfigure $index -background $::ms::data($w,selectbackground) \
                                                 -foreground $::ms::data($w,selectforeground);

                # Update the selected indexes list.
                lappend ::ms::data($w,selected_indexes) $index

                incr index
            }
        }
    }

    # Set the new 'preselected' index.
    set ::ms::data($w,preselected_index) $last

    # Set the active style.
    {*}$address configure -activestyle $::ms::current($w,activestyle)

    # Activate the 'preselected' index.
    {*}$address activate $::ms::data($w,preselected_index)

    # Adjust the listbox viewport so that the 'preselected' index will be visible.
    {*}$address see $::ms::data($w,preselected_index)

    # Fire up the selection event.
    event generate $::ms::addr($w,widget) <<ListboxSelect>>

    # Unset the temporary processed indexes list, if any.
    unset -nocomplain -- ::ms::temp(listbox,processed_indexes)

    return ""
}

## Select_All
#
# Manage the *select all* operation on a listbox widget that has the focus by selecting every
# index of the listbox.
# Its exact behavior depends on the selection mode currently in effect for the widget.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::listbox::Select_All { w } {
    # Check the widget's physical state.
    switch -- $::ms::current($w,state) {
        disabled { return "" }
    }

    # Check if there are items associated to the listbox.
    switch -- [llength $::ms::current($w,values)] {
        0   { return "" }
    }

    # Check if the widget is focussable or not.
    switch -- [::ms::Is_Focussable $w] {
        0   { return "" }
    }

    # Check the 'selectmode'.
    switch -- $::ms::current($w,selectmode) {
        single { return "" }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false { set address [list interp invokehidden {} $w] }
        true  { set address [list $w.listbox] }
    }

    # Update the selected indexes list.
    set ::ms::data($w,selected_indexes) [list ]

    # Select every listbox index by coloring them with the 'selected' colors.
    set index 0
    while { $index < [{*}$address size] } {
        {*}$address itemconfigure $index -background $::ms::data($w,selectbackground) \
                                         -foreground $::ms::data($w,selectforeground);

        # Update the selected indexes list.
        lappend ::ms::data($w,selected_indexes) $index

        incr index
    }

    # Set the new 'anchor' index.
    {*}$address selection anchor $::ms::data($w,preselected_index)

    # Set the active style.
    {*}$address configure -activestyle $::ms::current($w,activestyle)

    # Activate the 'preselected' index.
    {*}$address activate $::ms::data($w,preselected_index)

    # Fire up the selection event.
    event generate $::ms::addr($w,widget) <<ListboxSelect>>

    # Unset the temporary processed indexes list, if any.
    unset -nocomplain -- ::ms::temp(listbox,processed_indexes)

    return ""
}

## Select_None
#
# Manage the *select none* operation on a listbox widget that has the focus by deselecting every index
# except the last one selected (in both selection modes one index must always stay selected).
# Its exact behavior depends on the selection mode currently in effect for the widget.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::listbox::Select_None { w } {
    # Check the widget's physical state.
    switch -- $::ms::current($w,state) {
        disabled { return "" }
    }

    # Check if there are items associated to the listbox.
    switch -- [llength $::ms::current($w,values)] {
        0   { return "" }
    }

    # Check if the widget is focussable or not.
    switch -- [::ms::Is_Focussable $w] {
        0   { return "" }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false { set address [list interp invokehidden {} $w] }
        true  { set address [list $w.listbox] }
    }

    # Check the 'selectmode'.
    switch -- $::ms::current($w,selectmode) {
        single {
            # Check if the 'preselected' index is not selected.
            if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
                # Deselect the current 'preselected' index by coloring it with the 'not selected' colors.
                {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,background) \
                                                                            -foreground $::ms::data($w,foreground);

                # Set the 'preselected' index as the current selected index.
                set ::ms::data($w,preselected_index) [lindex $::ms::data($w,selected_indexes) 0]

                # Adjust the listbox viewport so that the 'preselected' index will be visible.
                {*}$address see $::ms::data($w,preselected_index)
            }
        }
        multiple {
            # Check if the 'preselected' index is not selected.
            if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
                # Set the 'preselected' index as the last selected index.
                set ::ms::data($w,preselected_index) [lindex $::ms::data($w,selected_indexes) end]
            }

            # Unselect every listbox index by coloring every index with the 'not selected' colors.
            set index 0
            while { $index < [{*}$address size] } {
                {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                 -foreground $::ms::data($w,foreground);

                incr index
            }

            # Re-select the 'preselected' index by coloring it with the 'selected' colors.
            {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,selectbackground) \
                                                                        -foreground $::ms::data($w,selectforeground);

            # Update the selected indexes list.
            set ::ms::data($w,selected_indexes) [list $::ms::data($w,preselected_index)]

            # Set the active style.
            {*}$address configure -activestyle $::ms::current($w,activestyle)

            # Activate the 'preselected' index.
            {*}$address activate $::ms::data($w,preselected_index)

            # Set the new 'anchor' index.
            {*}$address selection anchor $::ms::data($w,preselected_index)

            # Adjust the listbox viewport so that the 'preselected' index will be visible.
            {*}$address see $::ms::data($w,preselected_index)

            # Fire up the selection event.
            event generate $::ms::addr($w,widget) <<ListboxSelect>>
        }
    }

    # Unset the temporary processed indexes list, if any.
    unset -nocomplain -- ::ms::temp(listbox,processed_indexes)

    return ""
}

##############################
##                          ##
##     MOUSE SELECTIONS     ##
##                          ##
##############################

## ButtonPress
#
# Manage the **ButtonPress-1** event on the listbox widget by selecting or deselecting the index
# under the mouse depending on its selection state.
# Its exact behavior depends on the selection mode currently in effect for the widget.
#
# Where:
#
# w      Should be the widget's real address involved.
#
# x, y   Should be the (x,y) mouse pointer relative coordinates at the time of the event.
#        These values should be provided by the **%x** and **%y** binding options of the
#        **ButtonPress-1** event.
#
# It doesn't return anything.
proc ::ms::listbox::ButtonPress { w x y } {
    # Check the widget's physical state.
    switch -- $::ms::current($w,state) {
        disabled { return "" }
    }

    # Check if there are items associated to the listbox.
    switch -- [llength $::ms::current($w,values)] {
        0   { return "" }
    }

    # Check if the widget is focussable or not.
    switch -- [::ms::Is_Focussable $w] {
        0   { return "" }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false {
            set address [list interp invokehidden {} $w]

            # Set the x of the NE corner.
            set ::ms::temp(listbox,x,NE) [_winfo width  $w]

            # Set the y of the SW corner.
            set ::ms::temp(listbox,y,SW) [_winfo height $w]
        }
        true {
            set address [list $w.listbox]

            # Set the x of the NE corner.
            set ::ms::temp(listbox,x,NE) [_winfo width  $w.listbox]

            # Set the y of the SW corner.
            set ::ms::temp(listbox,y,SW) [_winfo height $w.listbox]
        }
    }

    # Set the possible start of a 'Drag' operation.
    set ::ms::temp(listbox,drag) 1

    # Set the current y as the previous one.
    set ::ms::temp(listbox,y,previous) $y

    # Set the new 'preselected' index as the closest index near the mouse pointer
    # coordinates where the 'ButtonPress' happened.
    set ::ms::data($w,preselected_index) [{*}$address index @$x,$y]

    # Check the 'selectmode'.
    switch -- $::ms::current($w,selectmode) {
        single {
            # Check if the 'preselected' index is not selected.
            if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
                # Get the current 'anchor' index.
                set anchor [{*}$address index anchor]

                # Deselect the current 'anchor' index by coloring it with the 'not selected' colors.
                {*}$address itemconfigure $anchor -background $::ms::data($w,background) \
                                                  -foreground $::ms::data($w,foreground);

                # Select the 'preselected' index by coloring it with the 'selected' colors.
                {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,selectbackground) \
                                                                            -foreground $::ms::data($w,selectforeground);

                # Update the selected indexes list.
                set ::ms::data($w,selected_indexes) [list $::ms::data($w,preselected_index)]

                # Set the new 'anchor' index.
                {*}$address selection anchor $::ms::data($w,preselected_index)

                # Set the active style.
                {*}$address configure -activestyle $::ms::current($w,activestyle)

                # Activate the 'preselected' index.
                {*}$address activate $::ms::data($w,preselected_index)

                # Fire up the selection event.
                event generate $::ms::addr($w,widget) <<ListboxSelect>>
            }
        }
        multiple {
            # Check if the 'preselected' index is selected or not.
            set index [lsearch -exact $::ms::data($w,selected_indexes) $::ms::data($w,preselected_index)]
            switch -- $index {
                -1  {
                    ##########################################
                    ##                                      ##
                    ##     SELECT THE PRESELECTED INDEX     ##
                    ##                                      ##
                    ##########################################

                    # Select the 'preselected' index by coloring it with the 'selected' colors.
                    {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,selectbackground) \
                                                                                -foreground $::ms::data($w,selectforeground);

                    # Update the selected indexes list.
                    lappend ::ms::data($w,selected_indexes) $::ms::data($w,preselected_index)

                    # Set the new 'anchor' index.
                    {*}$address selection anchor $::ms::data($w,preselected_index)

                    # Set the active style.
                    {*}$address configure -activestyle $::ms::current($w,activestyle)

                    # Activate the 'preselected' index.
                    {*}$address activate $::ms::data($w,preselected_index)

                    # Fire up the selection event.
                    event generate $::ms::addr($w,widget) <<ListboxSelect>>
                }
                default {
                    # Check if there is only one selected index.
                    switch -- [llength $::ms::data($w,selected_indexes)] {
                        1   {
                            ########################
                            ##                    ##
                            ##     DO NOTHING     ##
                            ##                    ##
                            ########################

                            # Safeguard.
                            # Set the active style.
                            {*}$address configure -activestyle $::ms::current($w,activestyle)

                            # Safeguard.
                            # Set the 'anchor' index.
                            {*}$address selection anchor $::ms::data($w,preselected_index)

                            # Safeguard.
                            # Activate the 'preselected' index.
                            {*}$address activate $::ms::data($w,preselected_index)
                        }
                        default {
                            ############################################
                            ##                                        ##
                            ##     DESELECT THE PRESELECTED INDEX     ##
                            ##                                        ##
                            ############################################

                            # Select the 'preselected' index by coloring it with the 'selected' colors.
                            {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,preselectbackground) \
                                                                                        -foreground $::ms::data($w,preselectforeground);

                            # Update the selected indexes list.
                            set ::ms::data($w,selected_indexes) [lremove $::ms::data($w,selected_indexes) $index]

                            # Set the new 'anchor' index.
                            {*}$address selection anchor [lindex $::ms::data($w,selected_indexes) end]

                            # Remove the active style.
                            {*}$address configure -activestyle none

                            # Fire up the selection event.
                            event generate $::ms::addr($w,widget) <<ListboxSelect>>
                        }
                    }
                }
            }

            # Set the processed indexes list.
            set ::ms::temp(listbox,processed_indexes) [list $::ms::data($w,preselected_index)]
        }
    }

    # Check if the widget is already focussed.
    switch -- [::ms::listbox::Pathname_Cmd $w instate [list focus]] {
        0   {
            # Focus the widget.
            _focus -force $::ms::addr($w,widget)

            # Change the widget's dynamic state to 'pressed focus'.
            ::ms::listbox::Pathname_Cmd $w state [list pressed focus]
        }
        1   {
            # Change the widget's dynamic state to 'pressed'.
            ::ms::listbox::Pathname_Cmd $w state [list pressed]
        }
    }

    return ""
}

## ButtonPress_Motion
#
# Manage the **B1-Motion** event on the listbox widget by selecting or deselecting the index under
# the mouse depending on its selection state. It also extends the current selection.
# If the mouse is outside the widget scrolls the widget up or down (depending on the mouse direction).
# Its exact behavior depends on the selection mode currently in effect for the widget.
#
# Where:
#
# w      Should be the widget's real address involved.
#
# x, y   Should be the (x,y) mouse pointer relative coordinates at the time of the event.
#        These values should be provided by the **%x** and **%y** binding options of the
#        **B1-Motion** event.
#
# It doesn't return anything.
proc ::ms::listbox::ButtonPress_Motion { w x y } {
    # Check the widget's physical state.
    switch -- $::ms::current($w,state) {
        disabled { return "" }
    }

    # Check if there are items associated to the listbox.
    switch -- [llength $::ms::current($w,values)] {
        0   { return "" }
    }

    # Check if the widget is focussable or not.
    switch -- [::ms::Is_Focussable $w] {
        0   { return "" }
    }

    # Check if there is an ongoing 'Drag' operation.
    switch -- [info exists ::ms::temp(listbox,drag)] {
        0   { return "" }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false { set address [list interp invokehidden {} $w] }
        true  { set address [list $w.listbox] }
    }

    # Check if the mouse is outside the widget.
    if { ($x < 0) || ($x > $::ms::temp(listbox,x,NE)) || ($y < 0) || ($y > $::ms::temp(listbox,y,SW)) } {
        ###############################
        ##                           ##
        ##     SCROLL THE WIDGET     ##
        ##                           ##
        ###############################

        # Determine the direction of the scrolling.
        set direction [expr { $y-$::ms::temp(listbox,y,previous) }]
        if { $direction < 0 } {
            # Up
            ::ms::Scroll_Widget_Y $w -1 units
        } elseif { $direction > 0 } {
            # Down
            ::ms::Scroll_Widget_Y $w +1 units
        }

        # Update the previous y with the current one.
        set ::ms::temp(listbox,y,previous) $y

        return ""
    }

    ##########################################################
    ##                                                      ##
    ##     SELECT OR DESELECT THE INDEX UNDER THE MOUSE     ##
    ##                                                      ##
    ##########################################################

    # Update the previous y with the current one.
    set ::ms::temp(listbox,y,previous) $y

    # Get the 'current' index under the mouse pointer.
    set coords  [string cat "@" $x "," $y]
    set current [{*}$address index $coords]

    # Get the 'anchor' index.
    set anchor [{*}$address index anchor]

    # Check the 'selectmode'.
    switch -- $::ms::current($w,selectmode) {
        single {
            # Deselect the current 'anchor' index by coloring it with the 'not selected' colors.
            {*}$address itemconfigure $anchor -background $::ms::data($w,background) \
                                              -foreground $::ms::data($w,foreground);

            # Select the 'current' index by coloring it with the 'selected' colors.
            {*}$address itemconfigure $current -background $::ms::data($w,selectbackground) \
                                               -foreground $::ms::data($w,selectforeground);

            # Update the selected indexes list.
            set ::ms::data($w,selected_indexes) [list $current]

            # Set the new 'preselected' index.
            set ::ms::data($w,preselected_index) $current

            # Set the new 'anchor' index.
            {*}$address selection anchor $::ms::data($w,preselected_index)

            # Set the active style.
            {*}$address configure -activestyle $::ms::current($w,activestyle)

            # Activate the 'preselected' index.
            {*}$address activate $::ms::data($w,preselected_index)

            # Fire up the selection event.
            event generate $::ms::addr($w,widget) <<ListboxSelect>>

            return ""
        }
        multiple {
            # Check if the 'anchor' index is included in the processed indexes list.
            if { $anchor ni $::ms::temp(listbox,processed_indexes) } {
                # Set the new 'anchor' index.
                set anchor $current
                {*}$address selection anchor $anchor

                # Select the 'anchor' index by coloring it with the 'selected' colors.
                {*}$address itemconfigure $anchor -background $::ms::data($w,selectbackground) \
                                                  -foreground $::ms::data($w,selectforeground);

                # Update the selected indexes list.
                lappend ::ms::data($w,selected_indexes) $anchor

                # Update the processed indexes list.
                # Note that the 'anchor' index must always be the first index in the processed indexes list.
                set ::ms::temp(listbox,processed_indexes) [linsert $::ms::temp(listbox,processed_indexes) 0 $anchor]
            }

            # If the current 'preselected' index is not currently selected, color it with the 'not selected' colors.
            if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
                {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,background) \
                                                                            -foreground $::ms::data($w,foreground);
            }

            # Get the 'last' index processed.
            set last [lindex $::ms::temp(listbox,processed_indexes) end]

            # Check if the 'current' index was already processed or not.
            if { $current in $::ms::temp(listbox,processed_indexes) } {
                # Check if the 'current' index is the last index processed.
                if { $current == $last } {
                    # The mouse is moving inside the last processed index, nothing to do.
                    return ""
                } else {
                    # Among the listbox indexes that have been processed so far,
                    # re-process only the ones that are above or below the 'current' index (included).
                    if { $current > $last } {
                        ####################################################################################
                        ##                                                                                ##
                        ##     RE-PROCESS ONLY THE PROCESSED INDEXES THAT ARE ABOVE THE CURRENT INDEX     ##
                        ##                                                                                ##
                        ####################################################################################

                        set index $current
                        while { $index >= $last } {
                            # Check if the 'current' index is not also the 'anchor' index.
                            if { $index != $anchor } {
                                # Check if 'index' is selected or not.
                                set i [lsearch -exact $::ms::data($w,selected_indexes) $index]
                                switch -- $i {
                                    -1  {
                                        ##########################
                                        ##                      ##
                                        ##     SELECT INDEX     ##
                                        ##                      ##
                                        ##########################

                                        # Select 'index' by coloring it with the 'selected' colors.
                                        {*}$address itemconfigure $index -background $::ms::data($w,selectbackground) \
                                                                         -foreground $::ms::data($w,selectforeground);

                                        # Update the selected indexes list.
                                        lappend ::ms::data($w,selected_indexes) $index
                                    }
                                    default {
                                        ############################
                                        ##                        ##
                                        ##     DESELECT INDEX     ##
                                        ##                        ##
                                        ############################

                                        # Deselect 'index' by coloring it with the 'not selected' colors.
                                        {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                                         -foreground $::ms::data($w,foreground);

                                        # Update the selected indexes list.
                                        set ::ms::data($w,selected_indexes) [lremove $::ms::data($w,selected_indexes) $i]
                                    }
                                }

                                # Update the processed indexes list.
                                set i [lsearch -exact $::ms::temp(listbox,processed_indexes) $index]
                                switch -- $i {
                                    -1      {}
                                    default { set ::ms::temp(listbox,processed_indexes) [lremove $::ms::temp(listbox,processed_indexes) $i] }
                                }
                            }

                            incr index -1
                        }
                    } else {
                        ####################################################################################
                        ##                                                                                ##
                        ##     RE-PROCESS ONLY THE PROCESSED INDEXES THAT ARE BELOW THE CURRENT INDEX     ##
                        ##                                                                                ##
                        ####################################################################################

                        set index $current
                        while { $index <= $last } {
                            # Check if the 'current' index is not also the 'anchor' index.
                            if { $index != $anchor } {
                                # Check if 'index' is selected or not.
                                set i [lsearch -exact $::ms::data($w,selected_indexes) $index]
                                switch -- $i {
                                    -1  {
                                        ##########################
                                        ##                      ##
                                        ##     SELECT INDEX     ##
                                        ##                      ##
                                        ##########################

                                        # Select 'index' by coloring it with the 'selected' colors.
                                        {*}$address itemconfigure $index -background $::ms::data($w,selectbackground) \
                                                                         -foreground $::ms::data($w,selectforeground);

                                        # Update the selected indexes list.
                                        lappend ::ms::data($w,selected_indexes) $index
                                    }
                                    default {
                                        ############################
                                        ##                        ##
                                        ##     DESELECT INDEX     ##
                                        ##                        ##
                                        ############################

                                        # Deselect 'index' by coloring it with the 'not selected' colors.
                                        {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                                         -foreground $::ms::data($w,foreground);

                                        # Update the selected indexes list.
                                        set ::ms::data($w,selected_indexes) [lremove $::ms::data($w,selected_indexes) $i]
                                    }
                                }

                                # Update the processed indexes list.
                                set i [lsearch -exact $::ms::temp(listbox,processed_indexes) $index]
                                switch -- $i {
                                    -1      {}
                                    default { set ::ms::temp(listbox,processed_indexes) [lremove $::ms::temp(listbox,processed_indexes) $i] }
                                }
                            }

                            incr index
                        }
                    }
                }
            } else {
                # Check if the 'anchor' index is above or below the 'current' index.
                if { $anchor < $current } {
                    #########################################################
                    ##                                                     ##
                    ##     THE ANCHOR INDEX IS ABOVE THE CURRENT INDEX     ##
                    ##                                                     ##
                    #########################################################

                    # Among the listbox indexes that have been processed so far,
                    # re-process only the ones that are above the anchor.
                    foreach index $::ms::temp(listbox,processed_indexes) {
                        if { $index < $anchor } {
                            # Check if 'index' is selected or not.
                            set i [lsearch -exact $::ms::data($w,selected_indexes) $index]
                            switch -- $i {
                                -1  {
                                    ##########################
                                    ##                      ##
                                    ##     SELECT INDEX     ##
                                    ##                      ##
                                    ##########################

                                    # Select 'index' by coloring it with the 'selected' colors.
                                    {*}$address itemconfigure $index -background $::ms::data($w,selectbackground) \
                                                                     -foreground $::ms::data($w,selectforeground);

                                    # Update the selected indexes list.
                                    lappend ::ms::data($w,selected_indexes) $index
                                }
                                default {
                                    ############################
                                    ##                        ##
                                    ##     DESELECT INDEX     ##
                                    ##                        ##
                                    ############################

                                    # Deselect 'index' by coloring it with the 'not selected' colors.
                                    {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                                     -foreground $::ms::data($w,foreground);

                                    # Update the selected indexes list.
                                    set ::ms::data($w,selected_indexes) [lremove $::ms::data($w,selected_indexes) $i]
                                }
                            }

                            # Update the processed indexes list.
                            set i [lsearch -exact $::ms::temp(listbox,processed_indexes) $index]
                            set ::ms::temp(listbox,processed_indexes) [lremove $::ms::temp(listbox,processed_indexes) $i]
                        }
                    }

                    # Process all the indexes between the 'anchor' index (not included) and the 'current' index (included).
                    # Note that these indexes have been either never processed or previouly removed from the processed list.
                    set index [expr { $anchor+1 }]
                    while { $index <= $current } {
                        if { $index ni $::ms::temp(listbox,processed_indexes) } {
                            # Check if 'index' is selected or not.
                            set i [lsearch -exact $::ms::data($w,selected_indexes) $index]
                            switch -- $i {
                                -1  {
                                    ##########################
                                    ##                      ##
                                    ##     SELECT INDEX     ##
                                    ##                      ##
                                    ##########################

                                    # Select 'index' by coloring it with the 'selected' colors.
                                    {*}$address itemconfigure $index -background $::ms::data($w,selectbackground) \
                                                                     -foreground $::ms::data($w,selectforeground);

                                    # Update the selected indexes list.
                                    lappend ::ms::data($w,selected_indexes) $index
                                }
                                default {
                                    ############################
                                    ##                        ##
                                    ##     DESELECT INDEX     ##
                                    ##                        ##
                                    ############################

                                    # Deselect 'index' by coloring it with the 'not selected' colors.
                                    {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                                     -foreground $::ms::data($w,foreground);

                                    # Update the selected indexes list.
                                    set ::ms::data($w,selected_indexes) [lremove $::ms::data($w,selected_indexes) $i]
                                }
                            }

                            # Update the processed indexes list.
                            lappend ::ms::temp(listbox,processed_indexes) $index
                        }

                        incr index
                    }
                } else {
                    #########################################################
                    ##                                                     ##
                    ##     THE ANCHOR INDEX IS BELOW THE CURRENT INDEX     ##
                    ##                                                     ##
                    #########################################################

                    # Among the listbox indexes that have been processed so far,
                    # re-process only the ones that are below the anchor.
                    foreach index $::ms::temp(listbox,processed_indexes) {
                        if { $index > $anchor } {
                            # Check if 'index' is selected or not.
                            set i [lsearch -exact $::ms::data($w,selected_indexes) $index]
                            switch -- $i {
                                -1  {
                                    ##########################
                                    ##                      ##
                                    ##     SELECT INDEX     ##
                                    ##                      ##
                                    ##########################

                                    # Select 'index' by coloring it with the 'selected' colors.
                                    {*}$address itemconfigure $index -background $::ms::data($w,selectbackground) \
                                                                     -foreground $::ms::data($w,selectforeground);

                                    # Update the selected indexes list.
                                    lappend ::ms::data($w,selected_indexes) $index
                                }
                                default {
                                    ############################
                                    ##                        ##
                                    ##     DESELECT INDEX     ##
                                    ##                        ##
                                    ############################

                                    # Deselect 'index' by coloring it with the 'not selected' colors.
                                    {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                                     -foreground $::ms::data($w,foreground);

                                    # Update the selected indexes list.
                                    set ::ms::data($w,selected_indexes) [lremove $::ms::data($w,selected_indexes) $i]
                                }
                            }

                            # Update the processed indexes list.
                            set i [lsearch -exact $::ms::temp(listbox,processed_indexes) $index]
                            set ::ms::temp(listbox,processed_indexes) [lremove $::ms::temp(listbox,processed_indexes) $i]
                        }
                    }

                    # Process all the indexes between the 'anchor' index (not included) and the 'current' index (included).
                    # Note that these indexes have been either never processed or previouly removed from the processed list.
                    set index [expr { $anchor-1 }]
                    while { $index >= $current } {
                        if { $index ni $::ms::temp(listbox,processed_indexes) } {
                            # Check if 'index' is selected or not.
                            set i [lsearch -exact $::ms::data($w,selected_indexes) $index]
                            switch -- $i {
                                -1  {
                                    ##########################
                                    ##                      ##
                                    ##     SELECT INDEX     ##
                                    ##                      ##
                                    ##########################

                                    # Select 'index' by coloring it with the 'selected' colors.
                                    {*}$address itemconfigure $index -background $::ms::data($w,selectbackground) \
                                                                     -foreground $::ms::data($w,selectforeground);

                                    # Update the selected indexes list.
                                    lappend ::ms::data($w,selected_indexes) $index
                                }
                                default {
                                    ############################
                                    ##                        ##
                                    ##     DESELECT INDEX     ##
                                    ##                        ##
                                    ############################

                                    # Deselect 'index' by coloring it with the 'not selected' colors.
                                    {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                                     -foreground $::ms::data($w,foreground);

                                    # Update the selected indexes list.
                                    set ::ms::data($w,selected_indexes) [lremove $::ms::data($w,selected_indexes) $i]
                                }
                            }

                            # Update the processed indexes list.
                            lappend ::ms::temp(listbox,processed_indexes) $index
                        }

                        incr index -1
                    }
                }
            }

            # Set the new 'preselected' index.
            set ::ms::data($w,preselected_index) [lindex $::ms::temp(listbox,processed_indexes) end]

            # Check if the new 'preselected' index is a selected index.
            if { $::ms::data($w,preselected_index) in $::ms::data($w,selected_indexes) } {
                # Set the active style.
                {*}$address configure -activestyle $::ms::current($w,activestyle)

                # Activate the 'preselected' index.
                {*}$address activate $::ms::data($w,preselected_index)
            } else {
                # Color the new 'preselected' index with the 'preselected' colors.
                {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,preselectbackground) \
                                                                            -foreground $::ms::data($w,preselectforeground);

                # Set the active style.
                {*}$address configure -activestyle none
            }

            # Fire up the selection event.
            event generate $::ms::addr($w,widget) <<ListboxSelect>>

            return ""
        }
    }
}

## ButtonPress_MouseWheel
#
# Manage the **B1-MouseWheel** event on the listbox widget by selecting or deselecting the index
# under the mouse depending on its selection state. It also extends the current selection.
# Its exact behavior depends on the selection mode currently in effect for the widget.
#
# Where:
#
# w        Should be the widget's real address involved.
#
# amount   Should be an integer that specifies the amount of the movement.
#          This value is normally delivered by the **%D** binding option (**+120** or **-120**)
#          of the **B1-MouseWheel** event.
#
# x, y     Should be the (x,y) mouse pointer relative coordinates at the time of the event.
#          These values should be provided by the **%x** and **%y** binding options of the
#          **B1-MouseWheel** event.
#
# It doesn't return anything.
proc ::ms::listbox::ButtonPress_MouseWheel { w amount x y } {
    # Check the widget's physical state.
    switch -- $::ms::current($w,state) {
        disabled { return "" }
    }

    # Check if there are items associated to the listbox.
    switch -- [llength $::ms::current($w,values)] {
        0   { return "" }
    }

    # Check if the widget is focussable or not.
    switch -- [::ms::Is_Focussable $w] {
        0   { return "" }
    }

    # Check if there is an ongoing 'Drag' operation.
    switch -- [info exists ::ms::temp(listbox,drag)] {
        0   { return "" }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false {
            # Check if there is a vertical scrollbar linked to the widget.
            switch -- $::ms::current($w,yscrollcommand) {
                ""  {
                    # Scroll the innermost scrollable parent with an active vertical scrollbar by 'amount' of units.
                    # If there are no widget's scrollable parents with an active vertical scrollbar, do nothing.
                    ::ms::Scroll_Parent_Y $w $amount units

                    return ""
                }
            }
        }
        true {
            # Check if the widget's vertical scrollbar is active or not.
            switch -- $::ms::data($w,scrolly) {
                off {
                    # Scroll the innermost scrollable parent with an active vertical scrollbar by 'amount' of units.
                    # If there are no widget's scrollable parents with an active vertical scrollbar, do nothing.
                    ::ms::Scroll_Parent_Y $w $amount units

                    return ""
                }
            }
        }
    }

    # Scroll the widget vertical by 'amount' of units.
    ::ms::Scroll_Widget_Y $w $amount units

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        false { set address [list interp invokehidden {} $w] }
        true  { set address [list $w.listbox] }
    }

    # Get the 'current' index under the mouse pointer.
    set coords  [string cat "@" $x "," $y]
    set current [{*}$address index $coords]

    # Get the 'anchor' index.
    set anchor [{*}$address index anchor]

    # Check the 'selectmode'.
    switch -- $::ms::current($w,selectmode) {
        single {
            # Deselect the current 'anchor' index by coloring it with the 'not selected' colors.
            {*}$address itemconfigure $anchor -background $::ms::data($w,background) \
                                              -foreground $::ms::data($w,foreground);

            # Select the 'current' index by coloring it with the 'selected' colors.
            {*}$address itemconfigure $current -background $::ms::data($w,selectbackground) \
                                               -foreground $::ms::data($w,selectforeground);

            # Update the selected indexes list.
            set ::ms::data($w,selected_indexes) [list $current]

            # Set the new 'preselected' index.
            set ::ms::data($w,preselected_index) $current

            # Set the new 'anchor' index.
            {*}$address selection anchor $::ms::data($w,preselected_index)

            # Set the active style.
            {*}$address configure -activestyle $::ms::current($w,activestyle)

            # Activate the 'preselected' index.
            {*}$address activate $::ms::data($w,preselected_index)

            # Fire up the selection event.
            event generate $::ms::addr($w,widget) <<ListboxSelect>>

            return ""
        }
        multiple {
            # Check if the 'anchor' index is included in the processed indexes list.
            if { $anchor ni $::ms::temp(listbox,processed_indexes) } {
                # Set the new 'anchor' index.
                set anchor $current
                {*}$address selection anchor $anchor

                # Select the 'anchor' index by coloring it with the 'selected' colors.
                {*}$address itemconfigure $anchor -background $::ms::data($w,selectbackground) \
                                                  -foreground $::ms::data($w,selectforeground);

                # Update the selected indexes list.
                lappend ::ms::data($w,selected_indexes) $anchor

                # Update the processed indexes list.
                # Note that the 'anchor' index must always be the first index in the processed indexes list.
                set ::ms::temp(listbox,processed_indexes) [linsert $::ms::temp(listbox,processed_indexes) 0 $anchor]
            }

            # If the current 'preselected' index is not currently selected, color it with the 'not selected' colors.
            if { $::ms::data($w,preselected_index) ni $::ms::data($w,selected_indexes) } {
                {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,background) \
                                                                            -foreground $::ms::data($w,foreground);
            }

            # Get the 'last' index processed.
            set last [lindex $::ms::temp(listbox,processed_indexes) end]

            # Check if the 'current' index was already processed or not.
            if { $current in $::ms::temp(listbox,processed_indexes) } {
                # Check if the 'current' index is the last index processed.
                if { $current == $last } {
                    # The mouse is moving inside the last processed index, nothing to do.
                    return ""
                } else {
                    # Among the indexes that have been processed so far,
                    # re-process only the ones that are above or below the 'current' index (included).
                    if { $current > $last } {
                        ####################################################################################
                        ##                                                                                ##
                        ##     RE-PROCESS ONLY THE PROCESSED INDEXES THAT ARE ABOVE THE CURRENT INDEX     ##
                        ##                                                                                ##
                        ####################################################################################

                        set index $current
                        while { $index >= $last } {
                            # Check if the 'current' index is not also the 'anchor' index.
                            if { $index != $anchor } {
                                # Check if 'index' is selected or not.
                                set i [lsearch -exact $::ms::data($w,selected_indexes) $index]
                                switch -- $i {
                                    -1  {
                                        ##########################
                                        ##                      ##
                                        ##     SELECT INDEX     ##
                                        ##                      ##
                                        ##########################

                                        # Select 'index' by coloring it with the 'selected' colors.
                                        {*}$address itemconfigure $index -background $::ms::data($w,selectbackground) \
                                                                         -foreground $::ms::data($w,selectforeground);

                                        # Update the selected indexes list.
                                        lappend ::ms::data($w,selected_indexes) $index
                                    }
                                    default {
                                        ############################
                                        ##                        ##
                                        ##     DESELECT INDEX     ##
                                        ##                        ##
                                        ############################

                                        # Deselect 'index' by coloring it with the 'not selected' colors.
                                        {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                                         -foreground $::ms::data($w,foreground);

                                        # Update the selected indexes list.
                                        set ::ms::data($w,selected_indexes) [lremove $::ms::data($w,selected_indexes) $i]
                                    }
                                }

                                # Update the processed indexes list.
                                set i [lsearch -exact $::ms::temp(listbox,processed_indexes) $index]
                                switch -- $i {
                                    -1      {}
                                    default { set ::ms::temp(listbox,processed_indexes) [lremove $::ms::temp(listbox,processed_indexes) $i] }
                                }
                            }

                            incr index -1
                        }
                    } else {
                        ####################################################################################
                        ##                                                                                ##
                        ##     RE-PROCESS ONLY THE PROCESSED INDEXES THAT ARE BELOW THE CURRENT INDEX     ##
                        ##                                                                                ##
                        ####################################################################################

                        set index $current
                        while { $index <= $last } {
                            # Check if the 'current' index is not also the 'anchor' index.
                            if { $index != $anchor } {
                                # Check if 'index' is selected or not.
                                set i [lsearch -exact $::ms::data($w,selected_indexes) $index]
                                switch -- $i {
                                    -1  {
                                        ##########################
                                        ##                      ##
                                        ##     SELECT INDEX     ##
                                        ##                      ##
                                        ##########################

                                        # Select 'index' by coloring it with the 'selected' colors.
                                        {*}$address itemconfigure $index -background $::ms::data($w,selectbackground) \
                                                                         -foreground $::ms::data($w,selectforeground);

                                        # Update the selected indexes list.
                                        lappend ::ms::data($w,selected_indexes) $index
                                    }
                                    default {
                                        ############################
                                        ##                        ##
                                        ##     DESELECT INDEX     ##
                                        ##                        ##
                                        ############################

                                        # Deselect 'index' by coloring it with the 'not selected' colors.
                                        {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                                         -foreground $::ms::data($w,foreground);

                                        # Update the selected indexes list.
                                        set ::ms::data($w,selected_indexes) [lremove $::ms::data($w,selected_indexes) $i]
                                    }
                                }

                                # Update the processed indexes list.
                                set i [lsearch -exact $::ms::temp(listbox,processed_indexes) $index]
                                switch -- $i {
                                    -1      {}
                                    default { set ::ms::temp(listbox,processed_indexes) [lremove $::ms::temp(listbox,processed_indexes) $i] }
                                }
                            }

                            incr index
                        }
                    }
                }
            } else {
                # Check if the 'anchor' index is above or below the 'current' index.
                if { $anchor < $current } {
                    #########################################################
                    ##                                                     ##
                    ##     THE ANCHOR INDEX IS ABOVE THE CURRENT INDEX     ##
                    ##                                                     ##
                    #########################################################

                    # Among the listbox indexes that have been processed so far,
                    # re-process only the ones that are above the anchor.
                    foreach index $::ms::temp(listbox,processed_indexes) {
                        if { $index < $anchor } {
                            # Check if 'index' is selected or not.
                            set i [lsearch -exact $::ms::data($w,selected_indexes) $index]
                            switch -- $i {
                                -1  {
                                    ##########################
                                    ##                      ##
                                    ##     SELECT INDEX     ##
                                    ##                      ##
                                    ##########################

                                    # Select 'index' by coloring it with the 'selected' colors.
                                    {*}$address itemconfigure $index -background $::ms::data($w,selectbackground) \
                                                                     -foreground $::ms::data($w,selectforeground);

                                    # Update the selected indexes list.
                                    lappend ::ms::data($w,selected_indexes) $index
                                }
                                default {
                                    ############################
                                    ##                        ##
                                    ##     DESELECT INDEX     ##
                                    ##                        ##
                                    ############################

                                    # Deselect 'index' by coloring it with the 'not selected' colors.
                                    {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                                     -foreground $::ms::data($w,foreground);

                                    # Update the selected indexes list.
                                    set ::ms::data($w,selected_indexes) [lremove $::ms::data($w,selected_indexes) $i]
                                }
                            }

                            # Update the processed indexes list.
                            set i [lsearch -exact $::ms::temp(listbox,processed_indexes) $index]
                            set ::ms::temp(listbox,processed_indexes) [lremove $::ms::temp(listbox,processed_indexes) $i]
                        }
                    }

                    # Process all the indexes between the 'anchor' index (not included) and the 'current' index (included).
                    # Note that these indexes have been either never processed or previouly removed from the processed list.
                    set index [expr { $anchor+1 }]
                    while { $index <= $current } {
                        if { $index ni $::ms::temp(listbox,processed_indexes) } {
                            # Check if 'index' is selected or not.
                            set i [lsearch -exact $::ms::data($w,selected_indexes) $index]
                            switch -- $i {
                                -1  {
                                    ##########################
                                    ##                      ##
                                    ##     SELECT INDEX     ##
                                    ##                      ##
                                    ##########################

                                    # Select 'index' by coloring it with the 'selected' colors.
                                    {*}$address itemconfigure $index -background $::ms::data($w,selectbackground) \
                                                                     -foreground $::ms::data($w,selectforeground);

                                    # Update the selected indexes list.
                                    lappend ::ms::data($w,selected_indexes) $index
                                }
                                default {
                                    ############################
                                    ##                        ##
                                    ##     DESELECT INDEX     ##
                                    ##                        ##
                                    ############################

                                    # Deselect 'index' by coloring it with the 'not selected' colors.
                                    {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                                     -foreground $::ms::data($w,foreground);

                                    # Update the selected indexes list.
                                    set ::ms::data($w,selected_indexes) [lremove $::ms::data($w,selected_indexes) $i]
                                }
                            }

                            # Update the processed indexes list.
                            lappend ::ms::temp(listbox,processed_indexes) $index
                        }

                        incr index
                    }
                } else {
                    #########################################################
                    ##                                                     ##
                    ##     THE ANCHOR INDEX IS BELOW THE CURRENT INDEX     ##
                    ##                                                     ##
                    #########################################################

                    # Among the listbox indexes that have been processed so far,
                    # re-process only the ones that are below the anchor.
                    foreach index $::ms::temp(listbox,processed_indexes) {
                        if { $index > $anchor } {
                            # Check if 'index' is selected or not.
                            set i [lsearch -exact $::ms::data($w,selected_indexes) $index]
                            switch -- $i {
                                -1  {
                                    ##########################
                                    ##                      ##
                                    ##     SELECT INDEX     ##
                                    ##                      ##
                                    ##########################

                                    # Select 'index' by coloring it with the 'selected' colors.
                                    {*}$address itemconfigure $index -background $::ms::data($w,selectbackground) \
                                                                     -foreground $::ms::data($w,selectforeground);

                                    # Update the selected indexes list.
                                    lappend ::ms::data($w,selected_indexes) $index
                                }
                                default {
                                    ############################
                                    ##                        ##
                                    ##     DESELECT INDEX     ##
                                    ##                        ##
                                    ############################

                                    # Deselect 'index' by coloring it with the 'not selected' colors.
                                    {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                                     -foreground $::ms::data($w,foreground);

                                    # Update the selected indexes list.
                                    set ::ms::data($w,selected_indexes) [lremove $::ms::data($w,selected_indexes) $i]
                                }
                            }

                            # Update the processed indexes list.
                            set i [lsearch -exact $::ms::temp(listbox,processed_indexes) $index]
                            set ::ms::temp(listbox,processed_indexes) [lremove $::ms::temp(listbox,processed_indexes) $i]
                        }
                    }

                    # Process all the indexes between the 'anchor' index (not included) and the 'current' index (included).
                    # Note that these indexes have been either never processed or previouly removed from the processed list.
                    set index [expr { $anchor-1 }]
                    while { $index >= $current } {
                        if { $index ni $::ms::temp(listbox,processed_indexes) } {
                            # Check if 'index' is selected or not.
                            set i [lsearch -exact $::ms::data($w,selected_indexes) $index]
                            switch -- $i {
                                -1  {
                                    ##########################
                                    ##                      ##
                                    ##     SELECT INDEX     ##
                                    ##                      ##
                                    ##########################

                                    # Select 'index' by coloring it with the 'selected' colors.
                                    {*}$address itemconfigure $index -background $::ms::data($w,selectbackground) \
                                                                     -foreground $::ms::data($w,selectforeground);

                                    # Update the selected indexes list.
                                    lappend ::ms::data($w,selected_indexes) $index
                                }
                                default {
                                    ############################
                                    ##                        ##
                                    ##     DESELECT INDEX     ##
                                    ##                        ##
                                    ############################

                                    # Deselect 'index' by coloring it with the 'not selected' colors.
                                    {*}$address itemconfigure $index -background $::ms::data($w,background) \
                                                                     -foreground $::ms::data($w,foreground);

                                    # Update the selected indexes list.
                                    set ::ms::data($w,selected_indexes) [lremove $::ms::data($w,selected_indexes) $i]
                                }
                            }

                            # Update the processed indexes list.
                            lappend ::ms::temp(listbox,processed_indexes) $index
                        }

                        incr index -1
                    }
                }
            }

            # Set the new 'preselected' index.
            set ::ms::data($w,preselected_index) [lindex $::ms::temp(listbox,processed_indexes) end]

            # Check if the new 'preselected' index is a selected index.
            if { $::ms::data($w,preselected_index) in $::ms::data($w,selected_indexes) } {
                # Set the active style.
                {*}$address configure -activestyle $::ms::current($w,activestyle)

                # Activate the 'preselected' index.
                {*}$address activate $::ms::data($w,preselected_index)
            } else {
                # Color the new 'preselected' index with the 'preselected' colors.
                {*}$address itemconfigure $::ms::data($w,preselected_index) -background $::ms::data($w,preselectbackground) \
                                                                            -foreground $::ms::data($w,preselectforeground);

                # Set the active style.
                {*}$address configure -activestyle none
            }

            # Fire up the selection event.
            event generate $::ms::addr($w,widget) <<ListboxSelect>>

            return ""
        }
    }
}

## ButtonRelease
#
# Manage the **ButtonRelease 1** event on the listbox widget.
#
# It doesn't return anything.
proc ::ms::listbox::ButtonRelease {} {
    unset -nocomplain -- ::ms::temp(listbox,drag) \
                         ::ms::temp(listbox,processed_indexes) \
                         ::ms::temp(listbox,x,NE) \
                         ::ms::temp(listbox,y,previous) \
                         ::ms::temp(listbox,y,SW);

    return ""
}

#######################
##                   ##
##     SCROLLBAR     ##
##                   ##
#######################

## Scrollbar_ButtonPress
#
# Manage the **ButtonPress** event on a listbox widget's internal scrollbars.
#
# Where:
#
# w        Should be the widget's real address involved.
#
# orient   Specifies a string (**horizontal** or **vertical**) indicating
#          the orientation of the scrollbar.
#
# x, y     Should be the (x,y) mouse pointer relative coordinates at the time of the event.
#          These values should be provided by the **%x** and **%y** binding options of the **ButtonPress** event.
#
# It doesn't return anything.
proc ::ms::listbox::Scrollbar_ButtonPress { w orient x y }  {
    set ::ms::temp(xpress) $x
    set ::ms::temp(ypress) $y

    switch -- $orient {
        horizontal {
            switch -glob -- [$w.x identify $x $y] {
                "*leftarrow"  { ::ms::Scroll_Widget_X $w -1 units }
                "*rightarrow" { ::ms::Scroll_Widget_X $w +1 units }
                "*grip"  -
                "*thumb" {
                    set ::ms::temp(drag_allowed) yes

                    set xviews [$w.x get]
                    set xview1 [lindex $xviews 0]
                    set xview2 [lindex $xviews 1]

                    # Compute the fraction for the center of the thumb.
                    set ::ms::temp(fraction) [expr { ($xview2+$xview1)*0.5 }]
                }
                "*trough" {
                    # Get the fraction for the center of the thumb.
                    set ::ms::temp(fraction) [$w.x fraction $x $y]

                    # Check if 'parent' has an active horizontal scrollbar linked to it.
                    switch -- $::ms::data($w,scrollx) {
                        on  {
                            switch -- $::ms::clickaction {
                                jump {
                                    # Jump to the location on the scrollbar that was clicked.
                                    ::ms::listbox::Pathname_Cmd $w xview moveto $::ms::temp(fraction)
                                }
                                scroll {
                                    set xviews [$w.x get]
                                    set xview1 [lindex $xviews 0]
                                    set xview2 [lindex $xviews 1]

                                    if { $::ms::temp(fraction) < $xview1 } {
                                        # The User has click on the left trough.

                                        # Scroll the thumb by one page towards the left.
                                        ::ms::listbox::Pathname_Cmd $w xview scroll -1 pages

                                        set ::ms::temp(drag_allowed) yes
                                    } elseif { $::ms::temp(fraction) > $xview2 } {
                                        # The User has click on the right trough.

                                        # Scroll the thumb by one page towards the right.
                                        ::ms::listbox::Pathname_Cmd $w xview scroll 1 pages

                                        set ::ms::temp(drag_allowed) yes
                                    } else {
                                        # The User has click on the thumb (???).

                                        set ::ms::temp(drag_allowed) no
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        vertical {
            switch -glob -- [$w.y identify $x $y] {
                "*uparrow"   { ::ms::Scroll_Widget_Y $w -1 units }
                "*downarrow" { ::ms::Scroll_Widget_Y $w +1 units }
                "*grip"  -
                "*thumb" {
                    set ::ms::temp(drag_allowed) yes

                    set yviews [$w.y get]
                    set yview1 [lindex $yviews 0]
                    set yview2 [lindex $yviews 1]

                    # Compute the fraction for the center of the thumb.
                    set ::ms::temp(fraction) [expr { ($yview2+$yview1)*0.5 }]
                }
                "*trough" {
                    # Get the fraction for the center of the thumb.
                    set ::ms::temp(fraction) [$w.y fraction $x $y]

                    # Check if 'parent' has an active vertical scrollbar linked to it.
                    switch -- $::ms::data($w,scrolly) {
                        on  {
                            switch -- $::ms::clickaction {
                                jump {
                                    # Jump to the location on the scrollbar that was clicked.
                                    ::ms::listbox::Pathname_Cmd $w yview moveto $::ms::temp(fraction)
                                }
                                scroll {
                                    set yviews [$w.y get]
                                    set yview1 [lindex $yviews 0]
                                    set yview2 [lindex $yviews 1]

                                    if { $::ms::temp(fraction) < $yview1 } {
                                        # The User has click on the top trough.

                                        # Scroll the thumb by one page towards the top.
                                        ::ms::listbox::Pathname_Cmd $w yview scroll -1 pages

                                        set ::ms::temp(drag_allowed) yes
                                    } elseif { $::ms::temp(fraction) > $yview2 } {
                                        # The User has click on the bottom trough.

                                        # Scroll the thumb by one page towards the bottom.
                                        ::ms::listbox::Pathname_Cmd $w yview scroll 1 pages

                                        set ::ms::temp(drag_allowed) yes
                                    } else {
                                        # The User has click on the thumb (???).
                                        set ::ms::temp(drag_allowed) no
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    return ""
}

## Scrollbar_ButtonRelease
#
# Manage the **ButtonRelease** event on a listbox widget's internal scrollbars.
#
# It doesn't return anything.
proc ::ms::listbox::Scrollbar_ButtonRelease {} {
    unset -nocomplain -- ::ms::temp(drag_allowed) \
                         ::ms::temp(fraction) \
                         ::ms::temp(xpress) \
                         ::ms::temp(ypress);

    return ""
}

## Scrollbar_Drag
#
# Manage the **B1-Motion** event on a listbox widget's internal scrollbars.
#
# Where:
#
# w        Should be the widget's real address involved.
#
# orient   Specifies a string (**horizontal** or **vertical**) indicating
#          the orientation of the scrollbar.
#
# x, y     Should be the (x,y) mouse pointer relative coordinates at the time of the event.
#          These values should be provided by the **%x** and **%y** binding options of the **B1-Motion** event.
#
# It doesn't return anything.
proc ::ms::listbox::Scrollbar_Drag { w orient x y } {
    # Safeguard.
    # Check if the 'Scrollbar_Drag' operation is allowed or not.
    switch -- [info exists ::ms::temp(drag_allowed)] {
        0   { return "" }
        1   {
            switch -- $::ms::temp(drag_allowed) {
                no  { return "" }
            }
        }
    }

    # Compute 'delta_x' and 'delta_y'.
    set delta_x [expr { $x-$::ms::temp(xpress) }]
    set delta_y [expr { $y-$::ms::temp(ypress) }]

    # Check the orientation.
    switch -- $orient {
        horizontal {
            # Compute the 'fraction' after the drag movement.
            set delta    [$w.x delta $delta_x $delta_y]
            set fraction [expr { $::ms::temp(fraction)+$delta }]

            # Move the horizontal scrollbar to 'fraction'.
            ::ms::listbox::Pathname_Cmd $w xview moveto $fraction
        }
        vertical {
            # Compute the 'fraction' after the drag movement.
            set delta    [$w.y delta $delta_x $delta_y]
            set fraction [expr { $::ms::temp(fraction)+$delta }]

            # Move the vertical scrollbar to 'fraction'.
            ::ms::listbox::Pathname_Cmd $w yview moveto $fraction
        }
    }

    return ""
}

## Scrollbar_Update
#
# Manage a listbox widget's scrollbars movements and displays.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::listbox::Scrollbar_Update { w } {
    update

    ##################################
    ##                              ##
    ##     HORIZONTAL SCROLLBAR     ##
    ##                              ##
    ##################################

    # Get 'xview1' and 'xview2'.
    set xviews [$w.x get]
    set xview1 [lindex $xviews 0]
    set xview2 [lindex $xviews 1]

    if { ($xview1 == 0) && ($xview2 == 1.0) } {
        # Check if the horizontal scrollbar is currently displayed.
        switch -- $::ms::data($w,scrollx) {
            on  {
                # Hide the horizontal scrollbar.
                _grid remove $w.x

                # Display the fake horizontal scrollbar.
                _grid $w.fake_x -column 0 \
                                  -padx [list 0  0] \
                                  -pady [list 8p 0] \
                                   -row 1 \
                                -sticky we;

                # Set the horizontal scrollbar status to 'off'.
                set ::ms::data($w,scrollx) off
            }
        }
    } else {
        # Check if the horizontal scrollbar is not currently displayed.
        switch -- $::ms::data($w,scrollx) {
            off {
                # Hide the fake horizontal scrollbar.
                _grid remove $w.fake_x

                # Display the horizontal scrollbar.
                _grid $w.x -column 0 \
                             -padx [list 0  0] \
                             -pady [list 8p 0] \
                              -row 1 \
                           -sticky we;

                # Set the horizontal scrollbar status to 'on'.
                set ::ms::data($w,scrollx) on
            }
        }
    }

    ################################
    ##                            ##
    ##     VERTICAL SCROLLBAR     ##
    ##                            ##
    ################################

    # Get 'yview1' and 'yview2'.
    set yviews [$w.y get]
    set yview1 [lindex $yviews 0]
    set yview2 [lindex $yviews 1]

    if { ($yview1 == 0) && ($yview2 == 1.0) } {
        # Check if the vertical scrollbar is currently displayed.
        switch -- $::ms::data($w,scrolly) {
            on  {
                # Hide the vertical scrollbar.
                _grid remove $w.y

                # Display the fake vertical scrollbar.
                _grid $w.fake_y -column 1 \
                                  -padx [list 8p 0] \
                                  -pady [list 0  0] \
                                   -row 0 \
                                -sticky ns;

                # Set the vertical scrollbar status to 'off'.
                set ::ms::data($w,scrolly) off
            }
        }
    } else {
        # Check if the vertical scrollbar is not currently displayed.
        switch -- $::ms::data($w,scrolly) {
            off {
                # Hide the fake vertical scrollbar.
                _grid remove $w.fake_y

                # Display the vertical scrollbar.
                _grid $w.y -column 1 \
                             -padx [list 8p 0] \
                             -pady [list 0  0] \
                              -row 0 \
                           -sticky ns;

                # Set the vertical scrollbar status to 'on'.
                set ::ms::data($w,scrolly) on
            }
        }
    }

    update idletasks

    return ""
}

#*EOF*