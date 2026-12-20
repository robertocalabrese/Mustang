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
# *option*             --> A mandatory parameter that must be substituted with a proper value.
# **option**           --> The command name or a mandatory parameter that must be written verbatim.
#
# ?*option*?           --> An optional parameter that must be substituted with a proper value.
# ?**option**?         --> An optional parameter that must be written verbatim.
#
# ?*option* *value*?   --> An optional 'key-value' parameter that must be substituted with proper values.
# ?**option** *value*? --> An optional 'key-value' parameter where the former must be written verbatim and
#                          the latter must be substituted with a proper value.

# Symbols meanings that may be used by the widget's infos:
#
# *text*               --> Italic.
# **text**             --> Bold.
# ***text***           --> Italic-bold
#
# ## text              --> Title.
# #### text            --> Chapter.
# ###### text          --> Sub-chapter.
#
# [text](https:\\...)  --> Link to an internet page.
# [text](/wiki/...)    --> Link to another file in the wiki.

## frame
#
#### DESCRIPTION:
#
# The frame command creates a new window (given by the *window* argument) and makes it into a frame widget.
# A frame widget is a container (to group other widgets together) but it can be used with
# other purposes too (as a spacer, as a colorbox, etc...).
#
# The frame command returns the pathname of the new window.
#
# Note 1: At the time this command is invoked, there must not exist a window with the same pathname,
#         but the pathname's parents must exists.
#         *Window* may be provided either as a short or as a real address, the address returned will be:
#            - A short address, if the *window* provided as input is a short address.
#            - A real address, if the *window* provided as input is a real address.
#
# Note 2: Depending on the **-scrollable** option value, two kinds of frame structures are possible.
#         The mustang simple frame (**-scrollable** false) is a single frame widget.
#         The mustang scrollable frame (**-scrollable** true) is a megawidget composed by an hull object (the megawidget container),
#         a border object, a viewport object, a frame object (the content), two scrollbar objects (displayed only when needed)
#         and two fake scrollbar objects (displayed only when needed).
#
# Additional options, described below, may be specified on the command line to configure aspects of the frame.
#
#### SYNOPSIS:
#
#   **frame**  *window* ?*option* *value*? ... ?*option* *value*?
#
#### WIDGET OPTIONS:
#
# Note: Every option listed here can be:
#          - Retrieved with the **configure** or **cget** command with no exceptions.
#          - Changed with the **configure** command, unless stated otherwise.
#
# **-background**         It's a list that specifies the color to use as background.
#                         See the **COLOR OPTION** section to know how this list should be composed.
#
#                         Note: This is a styleable option.
#
#                               If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                        Only the developer can.
#
#                               If it's not provided --> The widget will follow the **-background** specified in its style.
#                                                        If there isn't one, the **-background** of the **TFrame** style
#                                                        will be used instead.
#                                                        The **-background** will always abide by its mapping values, if any.
#                                                        Styles, mappings and states events are allowed to change its value.
#
#                         See also **-shellbackground**.
#
# **-backgroundimage**    This specifies an image to display on the toplevel's background within the border of the simple frame
#                         (i.e., the image will be clipped by the simple frame's highlight ring and border, if either are present)
#                         on top of the background; subwidgets of the simple frame will be drawn on top.
#                         The image must have been created with the image create command.
#                         If specified as the empty string, no image will be displayed.
#
#                         Note: It's only meaningful for simple frames.
#
#                         Note: This is a stylable option.
#
#                               If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                        Only the developer can.
#
#                               If it's not provided --> The widget will follow the **-backgroundimage** specified in its style.
#                                                        If there isn't one, the **-backgroundimage** of the **TFrame** style
#                                                        will be used instead.
#                                                        The **-backgroundimage** will not abide by its mapping values, if any.
#                                                        It is not supposed to change when the widget's 'dynamic' state changes.
#
#                         If not provided, defaults to the empty string.
#
#                         See also **-tile** in this section.
#
# **-bordercolor**        It's a list that specifies the color to use as bordercolor.
#                         See the **COLOR OPTION** section to know how this list should be composed.
#
#                         Note: It's only meaningful for widgets with a **solid** or **flat** relief.
#
#                         Note: It's only meaningful for themes that use the 'clam' engine (like the 'Halo' theme).
#
#                         Note: This is a styleable option.
#
#                               If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                        Only the developer can.
#
#                               If it's not provided --> The widget will follow the **-bordercolor** specified in its style.
#                                                        If there isn't one, the **-bordercolor** of the **TFrame** style
#                                                        will be used instead.
#                                                        The **-bordercolor** will always abide by its mapping values, if any.
#                                                        Styles, mappings and states events are allowed to change its value.
#
#                         See also **-borderwidth** and **-relief**.
#
# **-borderwidth**        Specifies the width of the three-dimensional border to draw around the outside of the widget,
#                         if such a border is being drawn.
#                         The **-relief** option typically determines this.
#
#                         The value may also be used when drawing three-dimensional effects in the widget's interior.
#                         The value may have any of the forms acceptable to [Tk_GetPixels](https://www.tcl-lang.org/man/tcl9.0/TkLib/GetPixels.html)
#                         (pixels, points, inches, millimeters or centimeters).
#
#                         Note: A value of **0** means no border.
#
#                         Note: Only working with reliefs that are not *flat*.
#
#                         Note: This is a styleable option.
#
#                               If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                        Only the developer can.
#
#                               If it's not provided --> The widget will follow the **-borderwidth** specified in its style.
#                                                        If there isn't one, the **-borderwidth** of the **TFrame** style
#                                                        will be used instead.
#                                                        The **-borderwidth** will not abide by its mapping values, if any.
#                                                        It is not supposed to change when the widget's dynamic state changes.
#
#                         See also **-bordercolor** and **-relief**.
#
# **-class**              Specifies a class for the widget.
#                         It is mainly used to make bindings for widgets that have the same class.
#
#                         Note: This option may only be provided while creating the widget.
#                               Attempts to change this value after the widget is created by using the **configure** command,
#                               will be ignored by mustang.
#
#                         If not provided, defaults to **TFrame**.
#
# **-cmenu**              Specifies the contextual menu address that will be assigned to the widget.
#
#                         Simple frame (**-scrollable false**):
#                            The contextual menu will be assign to the widget.
#                            If the *cmenu* value is the empty string or invalid, the contextual menu of the widget's
#                            toplevel (if any) will be used instead. If the widget's toplevel doesn't have a
#                            contextual menu, nothing will happen.
#
#                         Scrollable frame (**-scrollable true**):
#                            The contextual menu will be assign to the *content* and *border* objects of the megawidget.
#                            If the *cmenu* value is the empty string or invalid, the contextual menu of the widget's
#                            toplevel (if any) will be used instead. If the widget's toplevel doesn't have a
#                            contextual menu, nothing will happen.
#
#                            The *hull* and *fake scrollbars* objects will use the contextual menu of the widget's toplevel, if any.
#                            If the developer needs a different contextual menu for them, a variable called
#                            '::ms::data($short_addr,cmenu,shell)' can be set with a valid contextual menu address in
#                            order to be used instead of the toplevel one.
#
#                            Note: '$short_addr' must be the short address of the frame widget.
#                                  See the [tk](/wiki/commands/tk.md) command to know more about short and real address.
#
#                            If '::ms::data($short_addr,cmenu,shell)' is set with an empty string or with an invalid
#                            contextual menu address, it will be ignored and the contextual menu of the widget's toplevel
#                            (if any) will be used. If the widget's toplevel doesn't have a contextual menu, nothing will happen.
#
#                            The *viewport* and the *scrollbar* objects are not supposed to have a contextual menu and
#                            will not be link with any.
#
#                         Note: If '::ms::data($short_addr,cmenu,shell)' is set for a simple frame widget, it will be silently ignored.
#
#                         If not provided, defaults to the empty string.
#
#                         See also **-scrollable**.
#
# **-colormap**           Specifies a colormap to use for the window. The value may be either **new**, in which case a new colormap is
#                         created for the window and its children, or the name of another window (which must be on the same screen and
#                         have the same visual as *window*), in which case the new window will use the colormap from the specified window.
#                         If the **-colormap** option is not specified, the new window uses the default colormap of its screen.
#
#                         Note: This option may only be provided while creating the widget.
#                               Attempts to change this value after the widget is created by using the **configure** command,
#                               will be ignored by mustang.
#
#                         Note: It's only meaningful for simple frames.
#
#                         If not provided, defaults to the empty string.
#
#                         See also **-visual** in this section.
#
# **-container**          The value must be a boolean. If true, it means that this window will be used as a container in which some
#                         other application will be embedded (for example, a Tk toplevel can be embedded using the **-use** option).
#                         The window will support the appropriate window manager protocols for things like geometry requests.
#                         The window should not have any children of its own in this application.
#
#                         Note: This option may only be provided while creating the widget.
#                               Attempts to change this value after the widget is created by using the **configure** command,
#                               will be ignored by mustang.
#
#                         Note: It's only meaningful for simple frames.
#
#                         If not provided, defaults to **0**.
#
# **-cursor**             Specifies the mouse cursor to be used inside the widget.
#                         If an empty string is specified, it indicates that the widget should defer to it's parent for
#                         cursor specification.
#
#                         See the [cursors](/wiki/cursors/index.md) wiki page to know which cursors are allowed.
#
#                         Note: This is a styleable option.
#
#                               If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                        Only the developer can.
#
#                               If it's not provided --> The widget will follow the **-cursor** specified in its style.
#                                                        If there isn't one, the **-cursor** of the **TFrame** style
#                                                        will be used instead.
#                                                        The **-cursor** will not abide by its mapping values, if any.
#                                                        It is not supposed to change when the widget's dynamic state changes.
#
# **-darkcolor**          It's a list that specifies the color to use as darkcolor.
#                         See the **COLOR OPTION** section to know how this list should be composed.
#
#                         Note: It's only meaningful for scrollable frames.
#
#                         Note: It's only meaningful for scrollable frames with a relief that is not **flat** or **solid**.
#
#                         Note: It's only meaningful for themes that use the 'clam' engine (like the 'Halo' theme).
#
#                         Note: This is a styleable option.
#
#                               If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                        Only the developer can.
#
#                               If it's not provided --> The widget will follow the **-darkcolor** specified in its style.
#                                                        If there isn't one, the **-darkcolor** of the **TFrame** style
#                                                        will be used instead.
#                                                        The **-darkcolor** will always abide by its mapping values, if any.
#                                                        Styles, mappings and states events are allowed to change its value.
#
#                         See also **-lightcolor**.
#
# **-height**             Specifies the desired height for the widget in any of the forms acceptable to [Tk_GetPixels](https://www.tcl-lang.org/man/tcl9.0/TkLib/GetPixels.html)
#                         (pixels, points, inches, millimeters and centimeters).
#
#                         If this option is **0** then the widget will assume the minimum height possible that can accomodate
#                         it's content height. Negative values will be ignored.
#
#                         Note that scrollable frames will ignore height of '0'.
#                         This restriction is not necessary on Linux (or BSD), but in order to have the same behavior across operating systems
#                         a height value of '0' will not be accepted for scrollable frames.
#
#                         Note: "WINDOW MANAGERS"
#
#                             Any toplevel is managed by the *window manager*.
#                             Any widget's program-requested height may cause it's toplevel to change it's height as well.
#                             If the toplevel program-requested height is ignored (by the window manager),
#                             then any widget's program-requested height is ignored too (by Tk that follows the istructions
#                             received by the 'window manager').
#
#                             Some window managers ignores any toplevel program-requested height and demands only to the
#                             user to manually change the toplevel's height.
#
#                             Some window managers allows any toplevel program-requested height until the user will
#                             manually change the toplevel's height.
#                             Once the user has manually changed the toplevel's height, any subsequent toplevel program-requested
#                             height will be ignored.
#
#                             Others window managers allows any toplevel program-requested height in any circumstances.
#
#                         "Tk"
#
#                             Tk ignores any widget's program-requested height if the **grid** or **pack** geometry manager is used
#                             within the widget, since these geometry managers will override the widget's height in those cases.
#
#                         If not provided, defaults to **0** for simple frames and **500** pixels for scrollable frames.
#
#                         See also **-width**.
#
# **-lightcolor**         It's a list that specifies the color to use as lightcolor.
#                         See the **COLOR OPTION** section to know how this list should be composed.
#
#                         Note: It's only meaningful for scrollable frames.
#
#                         Note: It's only meaningful for scrollable frames with a relief that is not **flat** or **solid**.
#
#                         Note: It's only meaningful for themes that use the 'clam' engine (like the 'Halo' theme).
#
#                         Note: This is a styleable option.
#
#                               If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                        Only the developer can.
#
#                               If it's not provided --> The widget will follow the **-lightcolor** specified in its style.
#                                                        If there isn't one, the **-lightcolor** of the **TFrame** style
#                                                        will be used instead.
#                                                        The **-lightcolor** will always abide by its mapping values, if any.
#                                                        Styles, mappings and states events are allowed to change its value.
#
#                         See also **-darkcolor**.
#
# **-padding**            Specifies the internal padding for the widget.
#                         The padding is a list of up to four length specifications.
#                         The values must be in any of the forms acceptable to [Tk_GetPixels](https://www.tcl-lang.org/man/tcl9.0/TkLib/GetPixels.html)
#                         (pixels, points, inches, millimeters or centimeters).
#
#                         A list of four values specifies the left, top, right and bottom padding.
#                         A list of three values specifies the left, vertical, and right padding.
#                         A list of two values specifies the horizontal and the vertical padding
#                         A single value specifies the same padding all the way around the widget.
#
#                         When computing how large a window it needs, the widget will add this amount to the width it would
#                         normally need (as determined by the width of the things displayed in the widget).
#                         If the geometry manager can satisfy this request, the widget will end up with extra internal space
#                         to the left and/or right of what it displays inside.
#
#                         Note: Simple frames accepts a maximum of two values (horizontal and vertical padding).
#                               If more are provided, they will be ignored.
#
#                         Note: This is a styleable option.
#
#                               If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                        Only the developer can.
#
#                               If it's not provided --> The widget will follow the **-padding** specified in its style.
#                                                        If there isn't one, the **-padding** of the **TFrame** style
#                                                        will be used instead.
#                                                        The **-padding** will not abide by its mapping values, if any.
#                                                        It is not supposed to change when the widget's dynamic state changes.
#
# **-relief**             Specifies the three-dimensional effect desired for the widget.
#                         The value indicates how the widget's interior should appear relative to its exterior.
#                         For example, *raised* means the widget's interior should appear to protrude from the screen,
#                         relative to the exterior of the widget.
#
#                         The widget will accept as relief any of the following values:
#                            **flat**,
#                            **groove**,
#                            **raised**,
#                            **ridge**,
#                            **solid**,
#                            **sunken**.
#
#                         Note: This is a styleable option.
#
#                               If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                        Only the developer can.
#
#                               If it's not provided --> The widget will follow the **-relief** specified in its style.
#                                                        If there isn't one, the **-relief** of the **TFrame** style
#                                                        will be used instead.
#                                                        The **-relief** will not abide by its mapping values, if any.
#                                                        It is not supposed to change when the widget's dynamic state changes.
#
#                         See also **-bordercolor** and **-borderwidth**.
#
# **-scrollable**         Specifies a boolean value indicating wheter or not the widget should be scrollable.
#                         If **true**, a megawidget structure (with two scrollbars) will be constructed instead of a single frame widget.
#
#                         The scrollbars will be automatically managed by Tk with the following rules:
#                            The horizontal scrollbar is defined to be *needed* each time the widget's *content* width is bigger then
#                            the widget's *viewport* width and *not needed* when it's not.
#
#                            The vertical scrollbar is defined to be *needed* each time the widget's *content* height is bigger then
#                            the widget's *viewport* height and *not needed* when it's not.
#
#                            If a scrollbar is currently needed, then it will be displayed (if it's not already displayed).
#                            If a scrollbar is not currently needed, then it will not be displayed (or removed if it was
#                            already displayed).
#
#                         Note: This option may be provided while creating the widget.
#                               Attempts to change this value after the widget was created by using the **configure** command,
#                               will be ignored by mustang.
#
#                         If not provided, defaults to **false** (meaning no scrollbar).
#
# **-shellbackground**    It's a list that specifies the color to use as background structure.
#                         This color will be used in the interspaces between the mustang objects that compose the scrollable widget and
#                         should reflects the widget's parent background.
#                         See the **COLOR OPTION** section to know how this list should be composed.
#
#                         Note: It's only meaningful for scrollable frames.
#
#                         Note: This is a styleable option.
#
#                               If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                        Only the developer can.
#
#                               If it's not provided --> The widget will follow the **-shellbackground** specified in its style.
#                                                        If there isn't one, the **-shellbackground** of the **TFrame** style
#                                                        will be used instead.
#                                                        The **-shellbackground** will always abide by its mapping values, if any.
#                                                        Styles, mappings and states events are allowed to change its value.
#
#                                                        Note: The **-shellbackground** should change rarely, for example upon
#                                                              an **Activate**/**Deactivate** event.
#
#                         See also **-background**.
#
# **-state**              Specifies the state for the widget.
#                         Frames have only the **normal** state.
#
#                         Note: This option will be ignored if provided while creating the widget.
#                               Attempts to change this value after the widget was created, by using the **configure** command,
#                               will be ignored by mustang.
#
#                         It's set to **normal**.
#
# **-style**              Specifies a custom widget's style.
#                         The *style* provided should already exists at the time the widget is created.
#
#                         See the [style](/wiki/commands/style.md) wiki page to know more about styles.
#
#                         If not provided, defaults to **TFrame**.
#
# **-takefocus**          Determines whether or not the widget will accept the focus during keyboard traversal (e.g., **Tab**
#                         and **Shift-Tab**).
#
#                         Before setting the focus to a widget, the traversal scripts consult the value of the
#                         *-takefocus* option.
#                            **0** --> It means that the widget should be skipped entirely during keyboard traversal.
#                            **1** --> It means that the widget should receive the input focus as long as it is viewable
#                                      and all of its ancestors are mapped.
#
#                         Differently than Tk, mustang does not allow the empty string as a valid value.
#
#                         If not provided, defaults to **0**.
#
# **-tile**               It's a boolean value that specifies how to draw the background image on the simple frame.
#                         If true, the image will be tiled to fill the whole simple frame, with the origin of the first copy of the
#                         image being the top left of the interior of the simple frame.
#                         If false, the image will be centered within the simple frame.
#
#                         Note: It's only meaningful for simple frames.
#
#                         Note: This is a stylable option.
#
#                               If it's provided     --> Styles, mappings and states events cannot change its value.
#                                                        Only the developer can.
#
#                               If it's not provided --> The widget will follow the **-tile** specified in its style.
#                                                        If there isn't one, the **-tile** of the **TFrame** style
#                                                        will be used instead.
#                                                        The **-tile** will not abide by its mapping values, if any.
#                                                        It is not supposed to change when the widget's 'dynamic' state changes.
#
#                         If not provided, defaults to **0** (false).
#
#                         See also **-backgroundimage** in this section.
#
# **-visual**             Specifies visual information for the new window in any of the following forms:
#
#                            string   --> The string consists of a *class* name followed by an integer *depth*, with any amount of white
#                                         space in between.
#
#                                         *Class* selects what sort of visual is desired and must be one of **directcolor**, **grayscale**,
#                                         **greyscale**, **pseudocolor**, **staticcolor**, **staticgray**, **staticgrey**, or **truecolor**.
#
#                                         *Depth* specifies how many bits per pixel are needed for the visual.
#
#                            default  --> Use the default visual for *tkwin*'s screen.
#
#                            pathName --> Use the visual for the window given by *pathName*.
#                                         *pathName* must be the name of a window on the same screen as *tkwin*.
#
#                            number   --> Use the visual whose X identifier is number.
#
#                         If this option is not specified, the new window will use the default visual for its screen.
#
#                         Note: This option may only be provided while creating the widget.
#                               Attempts to change this value after the widget is created by using the **configure** command,
#                               will be ignored by mustang.
#
#                         Note: It's only meaningful for simple frames.
#
#                         If not provided, defaults to the empty string.
#
#                         See also **-colormap** in this section.
#
# **-width**              Specifies the desired width for the widget in any of the forms acceptable to [Tk_GetPixels](https://www.tcl-lang.org/man/tcl9.0/TkLib/GetPixels.html)
#                         (pixels, points, inches, millimeters and centimeters).
#
#                         If this option is **0** then the widget will assume the minimum width possible that can accomodate
#                         it's content width. Negative values will be ignored.
#
#                         Note that scrollable frames will ignore width of '0'.
#                         This restriction is not necessary on Linux (or BSD), but in order to have the same behavior across operating systems
#                         a width value of '0' will not be accepted for scrollable frames.
#
#                         Note: "WINDOW MANAGERS"
#
#                                   Any toplevel is managed by the *window manager*.
#                                   Any widget's program-requested width may cause it's toplevel to change it's width as well.
#                                   If the toplevel program-requested width is ignored (by the window manager),
#                                   then any widget's program-requested width is ignored too (by Tk that follows the istructions
#                                   received by the window manager).
#
#                                   Some window managers ignores any toplevel program-requested width and demands only to the
#                                   user to manually change the toplevel's width.
#
#                                   Some window managers allows any toplevel program-requested width until the user will
#                                   manually change the toplevel's width.
#                                   Once the user has manually changed the toplevel's width, any subsequent toplevel program-requested
#                                   width will be ignored.
#
#                                   Others window managers allows any toplevel program-requested width in any circumstances.
#
#                               "Tk"
#
#                                   Tk ignores any widget's program-requested width if the **grid** or **pack** geometry manager is used
#                                   within the widget, since these geometry managers will override the widget's width in those cases.
#
#                         If not provided, defaults to **0** for simple frames and **500** pixels for scrollable frames.
#
#                         See also **-height**.
#
# **-xscrollincrement**   Specifies an integer indicating the increment for the horizontal scrolling.
#
#                         If the value of this option is greater than zero, the horizontal view in the widget will be constrained so
#                         that the frame *x* coordinate at the left edge of the widget is always an even multiple of **xScrollIncrement**;
#                         furthermore, the units for scrolling (e.g., the change in view when the left and right arrows of a
#                         scrollbar are selected) will also be **xScrollIncrement**.
#                         If the value of this option is **0**, then horizontal scrolling is unconstrained.
#
#                         Note: The *-xscrollincrement* is meaningless and will be ignored for frames that are not scrollable.
#
#                         If not provided, defaults to **0**.
#
# **-yscrollincrement**   Specifies an integer indicating the increment for the vertical scrolling.
#
#                         If the value of this option is greater than zero, the vertical view in the widget will be constrained so
#                         that the frame *y* coordinate at the left edge of the widget is always an even multiple of **xScrollIncrement**;
#                         furthermore, the units for scrolling (e.g., the change in view when the left and right arrows of a
#                         scrollbar are selected) will also be **yScrollIncrement**.
#                         If the value of this option is zero, then vertical scrolling is unconstrained.
#
#                         Note: The *-yscrollincrement* is meaningless and will be ignored for frames that are not scrollable.
#
#                         If not provided, defaults to **0**.
#
#### WIDGET COMMAND:
#
# The frame command creates a new command whose name is the same as the pathname of the frame's window.
# This command may be used to invoke various operations on the widget.
# It has the following general form:
#
#   *window* *action* ?*arg* *arg* ... *arg*?
#
# *Window* is the name of the command, which is the same as the frame widget's pathname.
# *Actions* and the *arg*s determine the exact behavior of the *window* command.
#
# The following commands are possible for frame widgets:
#
#   *window* **cget** *option*
#     Returns the current value of the option given by *option*.
#     *Option* may be one of the widget's options accepted by the frame command (See **WIDGET OPTIONS**).
#
#   *window* **configure** ?*option*? ?*value*? ?*option* *value*? ... ?*option* *value*?
#     Query or modify the configuration options of the widget.
#
#     If no options are specified, returns a list describing all of the available options with their
#     default and current values.
#
#     If a single *option* is specified with no *value*, then the command returns a list describing its default
#     and current values.
#
#     If one or more *option value* pairs are specified, then the command modifies the given widget's option(s)
#     to have the given value(s) and the command returns an empty string.
#
#     Some options can only be setted at creation time.
#     See **WIDGET OPTIONS** to know which one is configurable and which one is not.
#
#   *window* **identify** **element** *x* *y*
#     Returns the name of the element under the point given by *x* and *y*, or an empty string if the mouse pointer does not lie within any element.
#     *X* and *y* are pixel coordinates relative to the widget.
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
#   *window* **see** *widget*
#     Adjust the view of *window* so that the address given by *widget*, a child of *window* (direct or not),
#     will be visible. If *widget* is already visible then the command has no effect.
#
#     Note: This command is only meaningful for scrollable frames.
#
#     Returns an empty string.
#
#   *window* **state** ?*statespec*?
#     Modify or inquire the widget's dynamic state.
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
#         Returns a list containing two elements.
#         Each element is a real fraction between **0** and **1.0**; together they describe the horizontal span
#         that is visible in the window.
#
#      *window* **xview** **moveto** *fraction*
#         Adjusts the view in the window so that *fraction* of the total width of the scrollable widget is off-screen to the left.
#         *Fraction* must be a fraction between **0** and **1.0**.
#
#      *window* **xview** **scroll** *number* *what*
#         This command shifts the view in the window left or right according to *number* and *what*.
#
#         *Number* must be an integer or a float, but not **0**.
#         If *number* is negative then information farther to the left becomes visible, if it is positive then information
#         farther to the right becomes visible.
#         If **0** is provided, the command will be ignored by mustang.
#
#         *what* must be either **pages** or **units**.
#         If *what* is **pages** then the view adjusts in units of nine-tenths of the *window*'s width.
#         If *what* is **units** then if *xscrollincrement* is greater than **0**, the horizontal view adjusts in units
#         of *xscrollincrement*; if *xscrollincrement* is lesser than or equal to **0**, the horizontal view adjusts in
#         units of one-tenths of the *window*'s width.
#
#     This command is only meaningful for scrollable widgets.
#
#   *window* **yview** ?args?
#     *window* **yview**
#        Returns a list containing two elements.
#        Each element is a real fraction between **0** and **1.0**; together they describe the vertical span that
#        is visible in the window.
#
#     *window* **yview** **moveto** *fraction*
#        Adjusts the view in the window so that *fraction* of the total height of the scrollable widget is off-screen to the top.
#        *Fraction* must be a fraction between **0** and **1.0**.
#
#     *window* **yview** **scroll** *number* *what*
#        This command shifts the view in the window up or down according to *number* and *what*.
#
#        *Number* must be an integer or a float, but not **0**.
#        If *number* is negative higher information becomes visible, if it is positive then lower information becomes visible.
#        If **0** is provided, the command will be ignored by mustang.
#
#        *what* must be either **pages** or **units**.
#        If *what* is **pages** then the view adjusts in units of nine-tenths of the *window*'s height.
#        If *what* is **units** then if *yscrollincrement* is greater than **0**, the vertical view adjusts in units
#        of *yscrollincrement*; if *yscrollincrement* is lesser than or equal to **0**, the vertical view adjusts in
#        units of one-tenths of the *window*'s height.
#
#     This command is only meaningful for scrollable widgets.
#
#### STATES:
#
# The frame widget supports only the **normal** state.
#
#### STYLING OPTIONS:
#
# Default style name: **TFrame**
#
# Every frame styleable option is supported and configurable with the [style](/wiki/commands/style.md) command.
# Valid styleable options of other widgets will be ignored.
# It is considered an error providing style options that are not managed by mustang or Tk.
#
# See the [style](/wiki/commands/style.md) wiki page to know more about styles.
#
#### BINDINGS:
#
# Mustang automatically creates several bindings for the frames in order to facilitate the developer work and
# augment the user experience at the same time.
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
###### SIMPLE FRAME:
#
# 1.  **MouseWheel** events will try to find the innermost widget's scrollable parent with an active vertical scrollbar and move that
#     scrollbar by one unit up or down (depending on the mousewheel direction).
#     If none of the widget's parents meets the required condition, nothing will happen.
#
# 2.  **Shift-MouseWheel** events will try to find the innermost widget's scrollable parent with an active horizontal scrollbar and
#     move that scrollbar by one unit left or right (depending on the mousewheel direction).
#     If none of the widget's parents meets the required condition, nothing will happen.
#
# 3.  **Control-MouseWheel** events will try to find the innermost widget's scrollable parent with an active vertical scrollbar and
#     move that scrollbar by one page up or down (depending on the mousewheel direction).
#     If none of the widget's parents meets the required condition, nothing will happen.
#
# 4.  **Control-Shift-MouseWheel** events will try to find the innermost widget's scrollable parent with an active horizontal scrollbar
#     and move that scrollbar by one page left or right (depending on the mousewheel direction).
#     If none of the widget's parents meets the required condition, nothing will happen.
#
# 5.  **TouchpadScroll** events may happen on two different planes, horizontal and vertical.
#     These two planes may involve different widgets depending on the active scrollbars on them and on the touchpad directions.
#
#        1 - **TouchpadScroll** events along the X axis will try to find the innermost widget's scrollable parent with an active horizontal
#            scrollbar and move that scrollbar by one unit towards the left or the right (depending on the direction of the touchpad event).
#            If none of the widget's parents meets the required condition, nothing will happen on the horizontal axis.
#
#        2 - **TouchpadScroll** events along the Y axis will try to find the innermost widget's scrollable parent with an active vertical
#            scrollbar and move that scrollbar by one unit towards the top or the bottom (depending on the direction of the touchpad event).
#            If none of the widget's parents meets the required condition, nothing will happen on the vertical axis.
#
# 6.  **Control-TouchpadScroll** events may happen on two different planes, horizontal and vertical.
#     These two planes may involve different widgets depending on the active scrollbars on them and on the touchpad directions.
#
#        1 - **Control-TouchpadScroll** events along the X axis will try to find the innermost widget's scrollable parent with an active
#            horizontal scrollbar and move that scrollbar by one page towards the left or the right (depending on the direction of the
#            touchpad event). If none of the widget's parents meets the required condition, nothing will happen on the horizontal axis.
#
#        2 - **Control-TouchpadScroll** events along the Y axis will try to find the innermost widget's scrollable parent with an active
#            vertical scrollbar and move that scrollbar by one page towards the top or the bottom (depending on the direction of the
#            touchpad event). If none of the widget's parents meets the required condition, nothing will happen on the vertical axis.
#
###### SCROLLABLE FRAME:
#
# 1.  If the widget have an active vertical scrollbar, **MouseWheel** events will scroll one unit towards the top or the bottom of
#     the widget (depending on the direction of the mousewheel event).
#
#     If the widget doesn't have an active vertical scrollbar, **MouseWheel** events will try to find the innermost widget's scrollable
#     parent with an active vertical scrollbar and move that scrollbar by one unit up or down (depending on the mousewheel direction).
#     If none of the widget's parents meets the required condition, nothing will happen.
#
# 2.  If the widget have an active horizontal scrollbar, **Shift-MouseWheel** events will scroll one unit towards the left or the right
#     of the widget (depending on the direction of the mousewheel event).
#
#     If the widget doesn't have an active horizontal scrollbar, **Shift-MouseWheel** events will try to find the innermost widget
#     scrollable parent with an active horizontal scrollbar and move that scrollbar by one unit left or right (depending on the
#     mousewheel direction).
#     If none of the widget's parents meets the required condition, nothing will happen.
#
# 3.  If the widget have an active vertical scrollbar, **Control-MouseWheel** events will scroll one page towards the top or the
#     bottom of the widget (depending on the direction of the mousewheel event).
#
#     If the widget doesn't have an active vertical scrollbar, **Control-MouseWheel** events will try to find the innermost widget
#     scrollable parent with an active vertical scrollbar and move that scrollbar by one page up or down (depending on the mousewheel
#     direction).
#     If none of the widget's parents meets the required condition, nothing will happen.
#
# 4.  If the widget have an active horizontal scrollbar, **Control-Shift-MouseWheel** events will scroll one page towards the left or
#     the right of the widget (depending on the direction of the mousewheel event).
#
#     If the widget doesn't have an active horizontal scrollbar, **Control-Shift-MouseWheel** events will try to find the innermost widget
#     scrollable parent with an active horizontal scrollbar and move that scrollbar by one page left or right (depending on the mousewheel
#     direction).
#     If none of the widget's parents meets the required condition, nothing will happen.
#
# 5.  **TouchpadScroll** events may happen on two different planes, horizontal and vertical.
#     These two planes may involve different widgets depending on the active scrollbars on them and on the touchpad directions.
#
#        1 - If the widget have an active horizontal scrollbar, **TouchpadScroll** events along the X axis will try will scroll the widget
#            scrollbar one unit towards the left or the right (depending on the direction of the touchpad event).
#
#            If the widget does not have an active horizontal scrollbar, **TouchpadScroll** events along the X axis will try to find the
#            innermost widget's scrollable parent with an active horizontal scrollbar and move that scrollbar by one unit towards the left
#            or the right (depending on the direction of the touchpad event).
#            If none of the widget's parents meets the required condition, nothing will happen on the horizontal axis.
#
#        2 - If the widget have an active vertical scrollbar, **TouchpadScroll** events along the Y axis will try will scroll the widget
#            scrollbar one unit towards the top or the bottom (depending on the direction of the touchpad event).
#
#            If the widget does not have an active vertical scrollbar, **TouchpadScroll** events along the Y axis will try to find the
#            innermost widget's scrollable parent with an active vertical scrollbar and move that scrollbar by one unit towards the top
#            or the bottom (depending on the direction of the touchpad event).
#            If none of the widget's parents meets the required condition, nothing will happen on the vertical axis.
#
# 6.  **Control-TouchpadScroll** events may happen on two different planes, horizontal and vertical.
#     These two planes may involve different widgets depending on the active scrollbars on them and on the touchpad directions.
#
#        1 - If the widget have an active horizontal scrollbar, **Control-TouchpadScroll** events along the X axis will try will scroll the
#            widget's scrollbar one page towards the left or the right (depending on the direction of the touchpad event).
#
#            If the widget does not have an active horizontal scrollbar, **Control-TouchpadScroll** events along the X axis will try to find
#            the innermost widget's scrollable parent with an active horizontal scrollbar and move that scrollbar by one page towards the left
#            or the right (depending on the direction of the touchpad event).
#            If none of the widget's parents meets the required condition, nothing will happen on the horizontal axis.
#
#        2 - If the widget have an active vertical scrollbar, **Control-TouchpadScroll** events along the Y axis will try will scroll the
#            widget's scrollbar one page towards the top or the bottom (depending on the direction of the touchpad event).
#
#            If the widget does not have an active vertical scrollbar, **Control-TouchpadScroll** events along the Y axis will try to find
#            the innermost widget's scrollable parent with an active vertical scrollbar and move that scrollbar by one page towards the top
#            or the bottom (depending on the direction of the touchpad event).
#            If none of the widget's parents meets the required condition, nothing will happen on the vertical axis.
#
###### INTERNAL MECHANISM:
#
# 1.  If the current theme follows the **clam** engine (like the 'Halo' theme) and the widget's styleable options (**-borderwidth**
#     and **-bordercolor**) allows it, everytime the mouse cursor enters the widget it will illuminate its borders to visually
#     indicate that the user is inside the widget.
#
# 2.  **ContextMenu** events will display the contextual menu associated with the widget.
#     See the **-cmenu** option for more details.
#
# The following behavior will happen if the widget has the focus or if one of its children has the focus but do not have a direct
# binding action setted for the key involved.
#
# Note: Under virtual machines, some of the bindings shortcut keys explained below may be different depending on the virtual
#       machine program used (Parallels, VirtualBox, VMWare...), on the host machine and on the virtualized operating system in use.
#
# 1.  The **Tab** key will change the focus to the next focussable widget while **Shift-Tab** key will change it to the previous
#     focussable widget.
#
# 2.  If the widget's vertical scrollbar is active:
#       - **Prior** Scrolls one page towards the top of the widget.
#       - **Next**  Scrolls one page towards the bottom of the widget.
#     If the widget's vertical scrollbar is not active or not present, mustang will try to find the innermost widget's scrollable
#     parent with an active vertical scrollbar and scroll that scrollbar.
#     If none of the widget's parents meets the required conditions, nothing will happen.
#
# 3.  If the widget's horizontal scrollbar is active:
#       - **Control-Prior** Scrolls one page towards the right of the widget.
#       - **Control-Next**  Scrolls one page towards the left of the widget.
#     If the widget's horizontal scrollbar is not active or not present, mustang will try to find the innermost widget's scrollable
#     parent with an active horizontal scrollbar and scroll that scrollbar.
#     If none of the widget's parents meets the required conditions, nothing will happen.
#
# There are other bindings in place for internal mechanism on the widget like **Activate/Deactivate**, **Configure**, **Destroy**,
# **Enter/Leave** and **FocusIn/FocusOut**.
#
# Scrollable frames have also **ButtonPress-1**, **B1-Motion** and **ButtonRelease-1** events setted on their scrollbar objects.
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
#   # Create a scrollable frame 600x600.
#   frame .f1 -borderwidth 2 \
#                  -height 600 \
#                  -relief solid \
#              -scrollable true \
#                   -style TFrame \
#               -takefocus true \
#                   -width 300;
#
#   # Focus the scrollable frame.
#   focus .f1
#
#   # Pack the scrollable frame and expand it in both directions.
#   pack .f1 -anchor nw \
#            -expand true \
#              -fill both \
#              -padx [list 15 15] \
#              -pady [list 15 15] \
#              -side top;
#
#   # Or alternatively:
#
#       ## Pack the scrollable frame and expanding it horizontally.
#       #pack .f1 -anchor center \
#       #         -expand true \
#       #           -fill x \
#       #           -padx [list 15 15] \
#       #           -pady [list 15 15] \
#       #           -side top;
#
#       ## ...or pack the scrollable frame and expanding it vertically.
#       #pack .f1 -anchor center \
#       #         -expand true \
#       #           -fill y \
#       #           -padx [list 15 15] \
#       #           -pady [list 15 15] \
#       #           -side top;
#
#       ## ...or pack the scrollable frame with no expansion.
#       #pack .f1 -anchor center \
#       #         -expand no \
#       #           -fill none \
#       #           -padx [list 15 15] \
#       #           -pady [list 15 15] \
#       #           -side top;
#
#   # You can also use 'grid' instead of 'pack'.
#   # If this is the case, comment the pack lines and comment out the grid lines.
#   # If this is not the case, leave the pack and grid lines as they are.
#
#       ## Grid the scrollable frame and expand it in both directions.
#       #grid .f1 -column 0 \
#       #           -padx [list 15 15] \
#       #           -pady [list 15 15] \
#       #            -row 0 \
#       #         -sticky nsew;
#
#       # Or alternatively:
#
#           ## Grid the scrollable frame and expanding it horizontally.
#           #grid .f1 -column 0 \
#           #           -padx [list 15 15] \
#           #           -pady [list 15 15] \
#           #            -row 0 \
#           #         -sticky ew;
#
#           ## ...or grid the scrollable frame and expanding it vertically.
#           #grid .f1 -column 0 \
#           #           -padx [list 15 15] \
#           #           -pady [list 15 15] \
#           #            -row 0 \
#           #         -sticky ns;
#
#           ## ...or grid the scrollable frame with no expansion.
#           #grid .f1 -column 0 \
#           #           -padx [list 15 15] \
#           #           -pady [list 15 15] \
#           #            -row 0 \
#           #         -sticky n;
#
#       ## Configure the internal toplevel rows and columns.
#       #grid rowconfigure    . [list 0] -weight 1
#       #grid columnconfigure . [list 0] -weight 1
#
#   # Create 120 labels positioned in two columns.
#   set row 0
#   set i 0
#   while { $i < 120 } {
#       label .f1.l$i -text [list "Label $i"]
#
#       grid .f1.l$i -column 0 \
#                      -padx [list 15 15] \
#                      -pady [list 15 15] \
#                       -row $row \
#                    -sticky we;
#
#       incr i
#
#       label .f1.l$i -text [list "Label $i"]
#
#       grid .f1.l$i -column 2 \
#                      -padx [list 15 15] \
#                      -pady [list 15 15] \
#                       -row $row \
#                    -sticky we;
#
#       incr row
#       incr i
#   }
#
#   # After 3 seconds, positions the viewpoint so that label 39 is visible.
#   after 3000 [list .f1 see .f1.l39]
#
#   # After 6 seconds, change the accent color to orange.
#   after 6000 [list set ::ms::accent orange]
#
#   # After 9 seconds, invert the colorscheme.
#   switch -- [tk windowingsystem] {
#       aqua {
#           switch -- [wm attributes . -isdark] {
#               0   { after 9000 [list set ::ms::colorscheme dark]  }
#               1   { after 9000 [list set ::ms::colorscheme light] }
#           }
#       }
#       default { after 9000 [list set ::ms::colorscheme dark] }
#   }
#
#   Note: You can change the example above so that the frame and labels in the example will use some custom styles.
#
#         # Create a new custom frame style and layout.
#         style layout MyCustomFrameStyle { Frame.border -sticky nsew }
#
#         style configure MyCustomFrameStyle -background SelectedTextBackgroundColor
#
#         # Create a new custom label style and layout.
#         style layout MyCustomLabelStyle {
#             Label.border -sticky nsew -border 1 -children {
#                 Label.padding -sticky nsew -border 1 -children {
#                     Label.label -sticky nsew
#                 }
#             }
#         }
#
#         style configure MyCustomLabelStyle -background SelectedTextBackgroundColor \
#                                                  -font NormalFont \
#                                            -foreground SelectedTextColor;
#
#         # ...and then apply these two styles to the relative widgets.
package provide ::ms::frame 0.1

####################################
##                                ##
##     _SIMPLE_FRAME BINDINGS     ##
##                                ##
####################################

# Activate/Deactivate
_bind _Simple_Frame <Activate>   { ::ms::frame::Pathname_Cmd %W state [list !background]; break }
_bind _Simple_Frame <Deactivate> { ::ms::frame::Pathname_Cmd %W state [list  background]; break }

# Configure
_bind _Simple_Frame <Configure> { ::ms::frame::Configure %W %w %h; break }

# Context menu
_bind _Simple_Frame <<ContextMenu>> { ::ms::Show_ContextMenu %W %X %Y cmenu; break }

# Destroy
_bind _Simple_Frame <Destroy> { ::ms::frame::Destroy %W; break }

# Enter/Leave
_bind _Simple_Frame <Enter> { ::ms::Hover %W %X %Y }
_bind _Simple_Frame <Leave> { ::ms::Hover %W %X %Y; break }

# FocusIn/FocusOut
_bind _Simple_Frame <FocusIn>  { ::ms::frame::Pathname_Cmd %W state [list focus]; break }
_bind _Simple_Frame <FocusOut> { ::ms::frame::FocusOut     %W; break }

# Tab/Shift-Tab keys

# For cycling widgets (forward and backward).
_bind _Simple_Frame <KeyPress-Tab>       { ::tk::TabToWindow [tk_focusNext %W]; break }
_bind _Simple_Frame <Shift-KeyPress-Tab> { ::tk::TabToWindow [tk_focusPrev %W]; break }

# For cycling notebook tabs (forward and backward).
_bind _Simple_Frame <Control-KeyPress-Tab>       { ::ms::notebook::Traverse_Cycle_Tab %W +1; break }
_bind _Simple_Frame <Control-Shift-KeyPress-Tab> { ::ms::notebook::Traverse_Cycle_Tab %W -1; break }

# Note: Some OS's define a goofy <Shift-Tab>/<Control-Shift-Tab> keysym.

# Check the windowing system.
switch -- $::ms::data(windowingsystem) {
    aqua -
    x11  {
        # This is needed for XFree86 systems and macOS.
        _bind _Simple_Frame <ISO_Left_Tab>         { ::tk::TabToWindow [tk_focusPrev %W]; break }
        _bind _Simple_Frame <Control-ISO_Left_Tab> { ::ms::notebook::Traverse_Cycle_Tab %W -1; break }

        # This seems to be correct on *some* HP systems.
        _bind _Simple_Frame <hpBackTab>         { ::tk::TabToWindow [tk_focusPrev %W]; break }
        _bind _Simple_Frame <Control-hpBackTab> { ::ms::notebook::Traverse_Cycle_Tab %W -1; break }
    }
}

# Mousewheel and Touchpad

# Try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one unit up or down (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Simple_Frame <MouseWheel> { ::ms::Scroll_Parent_Y %W %D units; break }

# Try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one unit left or right (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Simple_Frame <Shift-MouseWheel> { ::ms::Scroll_Parent_X %W %D units; break }

# Try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one page up or down (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Simple_Frame <Control-MouseWheel> { ::ms::Scroll_Parent_Y %W %D pages; break }

# Try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one page left or right (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Simple_Frame <Control-Shift-MouseWheel> { ::ms::Scroll_Parent_X %W %D pages; break }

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
_bind _Simple_Frame <TouchpadScroll> { ::ms::Touchpad_Parent %W %# %D units; break }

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
_bind _Simple_Frame <Control-TouchpadScroll> { ::ms::Touchpad_Parent %W %# %D pages; break }

##################################
##                              ##
##     _HULL_FRAME BINDINGS     ##
##                              ##
##################################

# Activate/Deactivate
_bind _Hull_Frame <Activate>   { ::ms::frame::Pathname_Cmd %W state [list !background]; break }
_bind _Hull_Frame <Deactivate> { ::ms::frame::Pathname_Cmd %W state [list  background]; break }

# Configure
_bind _Hull_Frame <Configure> { ::ms::frame::Configure %W %w %h; break }

# Context menu
_bind _Hull_Frame <<ContextMenu>> { ::ms::Show_ContextMenu %W %X %Y shell; break }

# Destroy
_bind _Hull_Frame <Destroy> { ::ms::frame::Destroy %W; break }

# FocusIn/FocusOut
_bind _Hull_Frame <Enter> { ::ms::Hover %W %X %Y; break }
_bind _Hull_Frame <Leave> { ::ms::Hover %W %X %Y; break }

# Mousewheel and Touchpad

# Try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one unit up or down (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Hull_Frame <MouseWheel> { ::ms::Scroll_Parent_Y %W %D units; break }

# Try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one unit left or right (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Hull_Frame <Shift-MouseWheel> { ::ms::Scroll_Parent_X %W %D units; break }

# Try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one page up or down (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Hull_Frame <Control-MouseWheel> { ::ms::Scroll_Parent_Y %W %D pages; break }

# Try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one page left or right (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Hull_Frame <Control-Shift-MouseWheel> { ::ms::Scroll_Parent_X %W %D pages; break }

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
_bind _Hull_Frame <TouchpadScroll> { ::ms::Touchpad_Parent %W %# %D units; break }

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
_bind _Hull_Frame <Control-TouchpadScroll> { ::ms::Touchpad_Parent %W %# %D pages; break }

####################################
##                                ##
##     _BORDER_FRAME BINDINGS     ##
##                                ##
####################################

# Contextual menu
_bind _Border_Frame <<ContextMenu>> { ::ms::Show_ContextMenu [_winfo parent %W] %X %Y cmenu; break }

# Enter/Leave
_bind _Border_Frame <Enter> { ::ms::Hover [_winfo parent %W] %X %Y; break }
_bind _Border_Frame <Leave> { ::ms::Hover [_winfo parent %W] %X %Y; break }

# Mousewheel and Touchpad

# If the widget's vertical scrollbar is active, move the widget's content zone by one unit
# up or down (depending on the mousewheel direction).
# Otherwise, try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one unit up or down (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Border_Frame <MouseWheel> { ::ms::Scroll_Widget_Y [_winfo parent %W] %D units; break }

# If the widget's horizontal scrollbar is active, move the widget's content zone by one unit
# left or right (depending on the mousewheel direction).
# Otherwise, try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one unit left or right (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Border_Frame <Shift-MouseWheel> { ::ms::Scroll_Widget_X [_winfo parent %W] %D units; break }

# If the widget's vertical scrollbar is active, move the widget's content zone by one page
# up or down (depending on the mousewheel direction).
# Otherwise, try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one page up or down (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Border_Frame <Control-MouseWheel> { ::ms::Scroll_Widget_Y [_winfo parent %W] %D pages; break }

# If the widget's horizontal scrollbar is active, move the widget's content zone by one page
# left or right (depending on the mousewheel direction).
# Otherwise, try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one page left or right (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Border_Frame <Control-Shift-MouseWheel> { ::ms::Scroll_Widget_X [_winfo parent %W] %D pages; break }
# Note: **TouchpadScroll** and **Control-TouchpadScroll** only works on Windows and macOS.
#       On Linux they will be ignored and touchpads movements will be processed as mousewheel events.

# This binding movement will happen on two different planes, horizontal (1) and vertical (2).
# These two planes may involve different widgets depending on the active scrollbars on them and on the
# touchpad direction.
#   1 - If the widget's horizontal scrollbar is active, move the widget's content zone by one unit
#       left or right (depending on the touchpad direction).
#       Otherwise, try to find the innermost widget's scrollable parent with an active horizontal scrollbar
#       and move that scrollbar by one unit left or right (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the horizontal axis.
#
#   2 - If the widget's vertical scrollbar is active, move the widget's content zone by one unit
#       up or down (depending on the touchpad direction).
#       Otherwise, try to find the innermost widget's scrollable parent with an active vertical scrollbar
#       and move that scrollbar by one unit up or down (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the vertical axis.
_bind _Border_Frame <TouchpadScroll> { ::ms::Touchpad_Widget [_winfo parent %W] %# %D units; break }

# This binding movement will happen on two different planes, horizontal (1) and vertical (2).
# These two planes may involve different widgets depending on the active scrollbars on them and on the
# touchpad direction.
#   1 - If the widget's horizontal scrollbar is active, move the widget's content zone by one page
#       left or right (depending on the touchpad direction).
#       Otherwise, try to find the innermost widget's scrollable parent with an active horizontal scrollbar
#       and move that scrollbar by one page left or right (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the horizontal axis.
#
#   2 - If the widget's vertical scrollbar is active, move the widget's content zone by one page
#       up or down (depending on the touchpad direction).
#       Otherwise, try to find the innermost widget's scrollable parent with an active vertical scrollbar
#       and move that scrollbar by one page up or down (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the vertical axis.
_bind _Border_Frame <Control-TouchpadScroll> { ::ms::Touchpad_Widget [_winfo parent %W] %# %D pages; break }

######################################
##                                  ##
##     _VIEWPORT_FRAME BINDINGS     ##
##                                  ##
######################################

# Configure
_bind _Viewport_Frame <Configure> { ::ms::frame::Configure [_winfo parent [_winfo parent %W]] %w %h; break }

########################################
##                                    ##
##     _SCROLLABLE_FRAME BINDINGS     ##
##                                    ##
########################################

# Contextual menu
_bind _Scrollable_Frame <<ContextMenu>> { ::ms::Show_ContextMenu [_winfo parent [_winfo parent [_winfo parent %W]]] %X %Y cmenu; break }

# Configure
_bind _Scrollable_Frame <Configure> { update; break }
# Enter/Leave
_bind _Scrollable_Frame <Enter> { ::ms::Hover [_winfo parent [_winfo parent [_winfo parent %W]]] %X %Y }
_bind _Scrollable_Frame <Leave> { ::ms::Hover [_winfo parent [_winfo parent [_winfo parent %W]]] %X %Y; break }

# FocusIn/FocusOut
_bind _Scrollable_Frame <FocusIn>  { ::ms::frame::Pathname_Cmd [_winfo parent [_winfo parent [_winfo parent %W]]] state [list focus]; break }
_bind _Scrollable_Frame <FocusOut> { ::ms::frame::FocusOut     [_winfo parent [_winfo parent [_winfo parent %W]]]; break }

# Tab/Shift-Tab keys

# For cycling widgets (forward and backward).
_bind _Scrollable_Frame <KeyPress-Tab>       { ::tk::TabToWindow [tk_focusNext [_winfo parent [_winfo parent [_winfo parent %W]]]]; break }
_bind _Scrollable_Frame <Shift-KeyPress-Tab> { ::tk::TabToWindow [tk_focusPrev [_winfo parent [_winfo parent [_winfo parent %W]]]]; break }

# For cycling notebook tabs (forward and backward).
_bind _Scrollable_Frame <Control-KeyPress-Tab>       { ::ms::notebook::Traverse_Cycle_Tab [_winfo parent [_winfo parent [_winfo parent %W]]] +1; break }
_bind _Scrollable_Frame <Control-Shift-KeyPress-Tab> { ::ms::notebook::Traverse_Cycle_Tab [_winfo parent [_winfo parent [_winfo parent %W]]] -1; break }

# Note: Some OS's define a goofy <Shift-Tab>/<Control-Shift-Tab> keysym.

# Check the windowing system.
switch -- $::ms::data(windowingsystem) {
    aqua -
    x11  {
        # This is needed for XFree86 systems and macOS.
        _bind _Scrollable_Frame <ISO_Left_Tab>         { ::tk::TabToWindow [tk_focusPrev [_winfo parent [_winfo parent [_winfo parent %W]]]]; break }
        _bind _Scrollable_Frame <Control-ISO_Left_Tab> { ::ms::notebook::Traverse_Cycle_Tab [_winfo parent [_winfo parent [_winfo parent %W]]] -1; break }

        # This seems to be correct on *some* HP systems.
        _bind _Scrollable_Frame <hpBackTab>         { ::tk::TabToWindow [tk_focusPrev [_winfo parent [_winfo parent [_winfo parent %W]]]]; break }
        _bind _Scrollable_Frame <Control-hpBackTab> { ::ms::notebook::Traverse_Cycle_Tab [_winfo parent [_winfo parent [_winfo parent %W]]] -1; break }
    }
}

# Mousewheel and Touchpad

# If the widget's vertical scrollbar is active, move the widget's content zone by one unit
# up or down (depending on the mousewheel direction).
# Otherwise, try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one unit up or down (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Scrollable_Frame <MouseWheel> { ::ms::Scroll_Widget_Y [_winfo parent [_winfo parent [_winfo parent %W]]] %D units; break }

# If the widget's horizontal scrollbar is active, move the widget's content zone by one unit
# left or right (depending on the mousewheel direction).
# Otherwise, try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one unit left or right (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Scrollable_Frame <Shift-MouseWheel> { ::ms::Scroll_Widget_X [_winfo parent [_winfo parent [_winfo parent %W]]] %D units; break }

# If the widget's vertical scrollbar is active, move the widget's content zone by one page
# up or down (depending on the mousewheel direction).
# Otherwise, try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one page up or down (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Scrollable_Frame <Control-MouseWheel> { ::ms::Scroll_Widget_Y [_winfo parent [_winfo parent [_winfo parent %W]]] %D pages; break }

# If the widget's horizontal scrollbar is active, move the widget's content zone by one page
# left or right (depending on the mousewheel direction).
# Otherwise, try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one page left or right (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Scrollable_Frame <Control-Shift-MouseWheel> { ::ms::Scroll_Widget_X [_winfo parent [_winfo parent [_winfo parent %W]]] %D pages; break }

# Note: **TouchpadScroll** and **Control-TouchpadScroll** only works on Windows and macOS.
#       On Linux they will be ignored and touchpads movements will be processed as mousewheel events.

# This binding movement will happen on two different planes, horizontal (1) and vertical (2).
# These two planes may involve different widgets depending on the active scrollbars on them and on the
# touchpad direction.
#   1 - If the widget's horizontal scrollbar is active, move the widget's content zone by one unit
#       left or right (depending on the touchpad direction).
#       Otherwise, try to find the innermost widget's scrollable parent with an active horizontal scrollbar
#       and move that scrollbar by one unit left or right (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the horizontal axis.
#
#   2 - If the widget's vertical scrollbar is active, move the widget's content zone by one unit
#       up or down (depending on the touchpad direction).
#       Otherwise, try to find the innermost widget's scrollable parent with an active vertical scrollbar
#       and move that scrollbar by one unit up or down (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the vertical axis.
_bind _Scrollable_Frame <TouchpadScroll> { ::ms::Touchpad_Widget [_winfo parent [_winfo parent [_winfo parent %W]]] %# %D units; break }

# This binding movement will happen on two different planes, horizontal (1) and vertical (2).
# These two planes may involve different widgets depending on the active scrollbars on them and on the
# touchpad direction.
#   1 - If the widget's horizontal scrollbar is active, move the widget's content zone by one page
#       left or right (depending on the touchpad direction).
#       Otherwise, try to find the innermost widget's scrollable parent with an active horizontal scrollbar
#       and move that scrollbar by one page left or right (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the horizontal axis.
#
#   2 - If the widget's vertical scrollbar is active, move the widget's content zone by one page
#       up or down (depending on the touchpad direction).
#       Otherwise, try to find the innermost widget's scrollable parent with an active vertical scrollbar
#       and move that scrollbar by one page up or down (depending on the touchpad direction).
#       If none of the widget's parent meets the required condition, don't do anything on the vertical axis.
_bind _Scrollable_Frame <Control-TouchpadScroll> { ::ms::Touchpad_Widget [_winfo parent [_winfo parent [_winfo parent %W]]] %# %D pages; break }

#########################################
##                                     ##
##     _X_SCROLLBAR_FRAME BINDINGS     ##
##                                     ##
#########################################

# ButtonPress
_bind _X_Scrollbar_Frame <ButtonPress-1>   { ::ms::frame::Scrollbar_ButtonPress [_winfo parent %W] horizontal %x %y; break }
_bind _X_Scrollbar_Frame <B1-Motion>       { ::ms::frame::Scrollbar_Drag        [_winfo parent %W] horizontal %x %y; break }
_bind _X_Scrollbar_Frame <ButtonRelease-1> { ::ms::frame::Scrollbar_ButtonRelease; break }

# Enter/Leave
_bind _X_Scrollbar_Frame <Enter> { ::ms::Hover [_winfo parent %W] %X %Y; break }
_bind _X_Scrollbar_Frame <Leave> { ::ms::Hover [_winfo parent %W] %X %Y; break }

# Mousewheel and Touchpad

# Move the frame content object by one unit left or right (depending on the mousewheel direction).
_bind _X_Scrollbar_Frame <Shift-MouseWheel> { ::ms::Scroll_Widget_X [_winfo parent %W] %D units; break }
_bind _X_Scrollbar_Frame <MouseWheel>       { ::ms::Scroll_Widget_X [_winfo parent %W] %D units; break }

# Move the frame content object by one page left or right (depending on the mousewheel direction).
_bind _X_Scrollbar_Frame <Control-Shift-MouseWheel> { ::ms::Scroll_Widget_X [_winfo parent %W] %D pages; break }
_bind _X_Scrollbar_Frame <Control-MouseWheel>       { ::ms::Scroll_Widget_X [_winfo parent %W] %D pages; break }

# Note: **TouchpadScroll** and **Control-TouchpadScroll** only works on Windows and macOS.
#       On Linux they will be ignored and touchpads movements will be processed as mousewheel events.

# Move the frame content object by one unit left or right (depending on the touchpad direction).
_bind _X_Scrollbar_Frame <TouchpadScroll> { ::ms::Touchpad_Widget_X [_winfo parent %W] %# %D units; break }

# Move the frame content object by one page left or right (depending on the touchpad direction).
_bind _X_Scrollbar_Frame <Control-TouchpadScroll> { ::ms::Touchpad_Widget_X [_winfo parent %W] %# %D pages; break }

#########################################
##                                     ##
##     _Y_SCROLLBAR_FRAME BINDINGS     ##
##                                     ##
#########################################

# ButtonPress
_bind _Y_Scrollbar_Frame <ButtonPress-1>   { ::ms::frame::Scrollbar_ButtonPress  [_winfo parent %W] vertical %x %y; break }
_bind _Y_Scrollbar_Frame <B1-Motion>       { ::ms::frame::Scrollbar_Drag         [_winfo parent %W] vertical %x %y; break }
_bind _Y_Scrollbar_Frame <ButtonRelease-1> { ::ms::frame::Scrollbar_ButtonRelease; break }

# Enter/Leave
_bind _Y_Scrollbar_Frame <Enter> { ::ms::Hover [_winfo parent %W] %X %Y; break }
_bind _Y_Scrollbar_Frame <Leave> { ::ms::Hover [_winfo parent %W] %X %Y; break }

# Mousewheel and Touchpad

# Move the frame content object by one unit up or down (depending on the mousewheel direction).
_bind _Y_Scrollbar_Frame <MouseWheel> { ::ms::Scroll_Widget_Y [_winfo parent %W] %D units; break }

# Move the frame content object by one page up or down (depending on the mousewheel direction).
_bind _Y_Scrollbar_Frame <Control-MouseWheel> { ::ms::Scroll_Widget_Y [_winfo parent %W] %D pages; break }

# Note: **TouchpadScroll** and **Control-TouchpadScroll** only works on Windows and macOS.
#       On Linux they will be ignored and touchpads movements will be processed as mousewheel events.

# Move the frame content object by one unit up or down (depending on the touchpad direction).
_bind _Y_Scrollbar_Frame <TouchpadScroll> { ::ms::Touchpad_Widget_Y [_winfo parent %W] %# %D units; break }

# Move the frame content object by one page up or down (depending on the touchpad direction).
_bind _Y_Scrollbar_Frame <Control-TouchpadScroll> { ::ms::Touchpad_Widget_Y [_winfo parent %W] %# %D pages; break }

##############################################
##                                          ##
##     _X_FAKE_SCROLLBAR_FRAME BINDINGS     ##
##                                          ##
##############################################

# Activate/Deactivate
_bind _X_Fake_Scrollbar_Frame <Activate>   { ::ms::frame::Pathname_Cmd [_winfo parent %W] state [list !background]; break }
_bind _X_Fake_Scrollbar_Frame <Deactivate> { ::ms::frame::Pathname_Cmd [_winfo parent %W] state [list  background]; break }

# Contextual menu
_bind _X_Fake_Scrollbar_Frame <<ContextMenu>> { ::ms::Show_ContextMenu [_winfo parent %W] %X %Y shell; break }

# Enter/Leave
_bind _X_Fake_Scrollbar_Frame <Enter> { ::ms::Hover [_winfo parent %W] %X %Y; break }
_bind _X_Fake_Scrollbar_Frame <Leave> { ::ms::Hover [_winfo parent %W] %X %Y; break }

# Try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one unit up or down (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _X_Fake_Scrollbar_Frame <MouseWheel> { ::ms::Scroll_Parent_Y [_winfo parent %W] %D units; break }

# Try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one unit left or right (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _X_Fake_Scrollbar_Frame <Shift-MouseWheel> { ::ms::Scroll_Parent_X [_winfo parent %W] %D units; break }

# Try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one page up or down (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _X_Fake_Scrollbar_Frame <Control-MouseWheel> { ::ms::Scroll_Parent_Y [_winfo parent %W] %D pages; break }

# Try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one page left or right (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _X_Fake_Scrollbar_Frame <Control-Shift-MouseWheel> { ::ms::Scroll_Parent_X [_winfo parent %W] %D pages; break }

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
_bind _X_Fake_Scrollbar_Frame <TouchpadScroll> { ::ms::Touchpad_Parent [_winfo parent %W] %# %D units; break }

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
_bind _X_Fake_Scrollbar_Frame <Control-TouchpadScroll> { ::ms::Touchpad_Parent [_winfo parent %W] %# %D pages; break }

##############################################
##                                          ##
##     _Y_FAKE_SCROLLBAR_FRAME BINDINGS     ##
##                                          ##
##############################################

# Activate/Deactivate
_bind _Y_Fake_Scrollbar_Frame <Activate>   { ::ms::frame::Pathname_Cmd [_winfo parent %W] state [list !background]; break }
_bind _Y_Fake_Scrollbar_Frame <Deactivate> { ::ms::frame::Pathname_Cmd [_winfo parent %W] state [list  background]; break }

# Contextual menu
_bind _Y_Fake_Scrollbar_Frame <<ContextMenu>> { ::ms::Show_ContextMenu [_winfo parent %W] %X %Y shell; break }

# Enter/Leave
_bind _Y_Fake_Scrollbar_Frame <Enter> { ::ms::Hover [_winfo parent %W] %X %Y; break }
_bind _Y_Fake_Scrollbar_Frame <Leave> { ::ms::Hover [_winfo parent %W] %X %Y; break }

# Try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one unit up or down (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Y_Fake_Scrollbar_Frame <MouseWheel> { ::ms::Scroll_Parent_Y [_winfo parent %W] %D units; break }

# Try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one unit left or right (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Y_Fake_Scrollbar_Frame <Shift-MouseWheel> { ::ms::Scroll_Parent_X [_winfo parent %W] %D units; break }

# Try to find the innermost widget's scrollable parent with an active vertical scrollbar
# and move that scrollbar by one page up or down (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Y_Fake_Scrollbar_Frame <Control-MouseWheel> { ::ms::Scroll_Parent_Y [_winfo parent %W] %D pages; break }

# Try to find the innermost widget's scrollable parent with an active horizontal scrollbar
# and move that scrollbar by one page left or right (depending on the mousewheel direction).
# If none of the widget's parent meets the required condition, don't do anything.
_bind _Y_Fake_Scrollbar_Frame <Control-Shift-MouseWheel> { ::ms::Scroll_Parent_X [_winfo parent %W] %D pages; break }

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
_bind _Y_Fake_Scrollbar_Frame <TouchpadScroll> { ::ms::Touchpad_Parent [_winfo parent %W] %# %D units; break }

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
_bind _Y_Fake_Scrollbar_Frame <Control-TouchpadScroll> { ::ms::Touchpad_Parent [_winfo parent %W] %# %D pages; break }

# Create the mustang **frame** package.
namespace eval ::ms::frame {
    # Set the 'non-styleable' frame option list.
    set ::ms::frame(non_styleable,options) [list class \
                                                 height \
                                                 cmenu \
                                                 colormap \
                                                 container \
                                                 scrollable \
                                                 state \
                                                 style \
                                                 takefocus \
                                                 width \
                                                 visual \
                                                 xscrollincrement \
                                                 yscrollincrement];

    # Set the 'styleable' frame option list.
    set ::ms::frame(styleable,options) [list background \
                                             backgroundimage \
                                             bordercolor \
                                             borderwidth \
                                             cursor \
                                             darkcolor \
                                             lightcolor \
                                             padding \
                                             relief \
                                             shellbackground \
                                             tile];

    # Set the default 'non-styleable' frame options values.
    set ::ms::default(frame,class)            TFrame
    set ::ms::default(frame,height)           0
    set ::ms::default(frame,cmenu)            {}
    set ::ms::default(frame,colormap)         {}
    set ::ms::default(frame,container)        0
    set ::ms::default(frame,scrollable)       false
    set ::ms::default(frame,state)            normal
    set ::ms::default(frame,style)            TFrame
    set ::ms::default(frame,takefocus)        0
    set ::ms::default(frame,visual)           {}
    set ::ms::default(frame,width)            0
    set ::ms::default(frame,xscrollincrement) 0
    set ::ms::default(frame,yscrollincrement) 0

    # Note: The default 'styleable' frame options values are always defined inside the current theme.
}

# Rename the original Tk **frame** and **ttk::frame** commands.
rename frame      _frame
rename ttk::frame _ttk_frame

# Create aliases for the mustang **frame** command.
interp alias {} frame      {} ::ms::frame::Command
interp alias {} ttk::frame {} ::ms::frame::Command

############################
##                        ##
##     WIDGET COMMAND     ##
##                        ##
############################

## Command
#
# Replace the Tk **frame** and **ttk::frame** widgets commands.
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
proc ::ms::frame::Command { window { args "" } } {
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
            set ::ms::default($w,class)            $::ms::default(frame,class)
            set ::ms::default($w,cmenu)            $::ms::default(frame,cmenu)
            set ::ms::default($w,colormap)         $::ms::default(frame,colormap)
            set ::ms::default($w,container)        $::ms::default(frame,container)
            set ::ms::default($w,height)           $::ms::default(frame,height)
            set ::ms::default($w,scrollable)       $::ms::default(frame,scrollable)
            set ::ms::default($w,state)            $::ms::default(frame,state)
            set ::ms::default($w,style)            $::ms::default(frame,style)
            set ::ms::default($w,takefocus)        $::ms::default(frame,takefocus)
            set ::ms::default($w,width)            $::ms::default(frame,width)
            set ::ms::default($w,visual)           $::ms::default(frame,visual)
            set ::ms::default($w,xscrollincrement) $::ms::default(frame,xscrollincrement)
            set ::ms::default($w,yscrollincrement) $::ms::default(frame,yscrollincrement)

            # Set the current widget's (not styleable) options.
            set ::ms::current($w,class)            $::ms::default(frame,class)
            set ::ms::current($w,cmenu)            $::ms::default(frame,cmenu)
            set ::ms::current($w,colormap)         $::ms::default(frame,colormap)
            set ::ms::current($w,container)        $::ms::default(frame,container)
            set ::ms::current($w,height)           $::ms::default(frame,height)
            set ::ms::current($w,scrollable)       $::ms::default(frame,scrollable)
            set ::ms::current($w,state)            $::ms::default(frame,state)
            set ::ms::current($w,style)            $::ms::default(frame,style)
            set ::ms::current($w,takefocus)        $::ms::default(frame,takefocus)
            set ::ms::current($w,visual)           $::ms::default(frame,visual)
            set ::ms::current($w,width)            $::ms::default(frame,width)
            set ::ms::current($w,xscrollincrement) $::ms::default(frame,xscrollincrement)
            set ::ms::current($w,yscrollincrement) $::ms::default(frame,yscrollincrement)

            # Set some widget's variables needed for internal mechanisms.
            set ::ms::data($w,classtype)  frame
            set ::ms::data($w,scrollx)    off
            set ::ms::data($w,scrolly)    off
            set ::ms::data($w,statespec)  $::ms::data(statespec,normal)
            set ::ms::data($w,xview1)     0
            set ::ms::data($w,xview2)     1.0
            set ::ms::data($w,xview_diff) 1.0
            set ::ms::data($w,yview1)     0
            set ::ms::data($w,yview2)     1.0
            set ::ms::data($w,yview_diff) 1.0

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
            #       To make a frame styleable option managed by the developer, just set your desired value
            #       for that option through the create or configure command, like:
            #
            #           **frame** *window* **-background** red
            #       or
            #           *window* **configure** **-background** red
            set ::ms::managed_by($w,background)      Tk
            set ::ms::managed_by($w,backgroundimage) Tk
            set ::ms::managed_by($w,bordercolor)     Tk
            set ::ms::managed_by($w,borderwidth)     Tk
            set ::ms::managed_by($w,cursor)          Tk
            set ::ms::managed_by($w,darkcolor)       Tk
            set ::ms::managed_by($w,lightcolor)      Tk
            set ::ms::managed_by($w,padding)         Tk
            set ::ms::managed_by($w,relief)          Tk
            set ::ms::managed_by($w,shellbackground) Tk
            set ::ms::managed_by($w,tile)            Tk

            #################################################
            ##                                             ##
            ##     CHECK THE WIDGET'S OPTIONS PROVIDED     ##
            ##                                             ##
            #################################################

            # Check the remaining options, if any.
            foreach { option value } $args {
                switch -- $option {
                    -background {
                        set value [::ms::Check_Color $value invalid]
                        switch -- $value {
                            invalid { continue }
                        }

                        set ::ms::current($w,background)    $value
                        set ::ms::managed_by($w,background) developer
                    }
                    -backgroundimage {
                        if { ($value eq "") || ($value in [image names]) } {
                            set ::ms::current($w,backgroundimage)    $value
                            set ::ms::managed_by($w,backgroundimage) developer
                        }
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
                    -cmenu {
                        set value [string trim $value]
                        if { ($value eq "") || ($value in $::ms::addr(menu)) } {
                            set ::ms::current($w,cmenu) $value
                        }
                    }
                    -colormap {
                        switch -- $value {
                            ""      -
                            "new"   {}
                            default {
                                switch -- [winfo exists $value] {
                                    0   { continue }
                                }
                            }
                        }

                        set ::ms::current($w,colormap) $value
                    }
                    -container {
                        switch -nocase -- $value {
                            0        -
                            no       -
                            off      -
                            false    -
                            disabled { set ::ms::current($w,container) 0 }
                            1        -
                            yes      -
                            on       -
                            true     -
                            enabled  { set ::ms::current($w,container) 1 }
                        }
                    }
                    -cursor {
                        set value [string tolower $value]
                        if { ($value eq "") || ($value in $::ms::machine(os,cursors)) } {
                            set ::ms::current($w,cursor)    $value
                            set ::ms::managed_by($w,cursor) developer
                        }
                    }
                    -darkcolor {
                        set value [::ms::Check_Color $value invalid]
                        switch -- $value {
                            invalid { continue }
                        }

                        set ::ms::current($w,darkcolor)    $value
                        set ::ms::managed_by($w,darkcolor) developer
                    }
                    -height {
                        set value [::ms::Check_Measure $value invalid]
                        switch -- $value {
                            invalid { continue }
                        }

                        set ::ms::current($w,height) $value
                    }
                    -lightcolor {
                        set value [::ms::Check_Color $value invalid]
                        switch -- $value {
                            invalid { continue }
                        }

                        set ::ms::current($w,lightcolor)    $value
                        set ::ms::managed_by($w,lightcolor) developer
                    }
                    -padding {
                        switch -- [llength $value] {
                            1   {
                                set value [::ms::Check_Measure $value invalid]
                                switch -- $value {
                                    invalid { continue }
                                }

                                set ::ms::current($w,padding) [list $value]
                            }
                            2   {
                                set pad_horizontal [::ms::Check_Measure [lindex $value 0] invalid]
                                switch -- $pad_horizontal {
                                    invalid { continue }
                                }

                                set pad_vertical [::ms::Check_Measure [lindex $value 1] invalid]
                                switch -- $pad_vertical {
                                    invalid { continue }
                                }

                                set ::ms::current($w,padding) [list $pad_horizontal $pad_vertical]
                            }
                            3   {
                                set pad_left [::ms::Check_Measure [lindex $value 0] invalid]
                                switch -- $pad_left {
                                    invalid { continue }
                                }

                                set pad_vertical [::ms::Check_Measure [lindex $value 1] invalid]
                                switch -- $pad_vertical {
                                    invalid { continue }
                                }

                                set pad_right [::ms::Check_Measure [lindex $value 2] invalid]
                                switch -- $pad_right {
                                    invalid { continue }
                                }

                                set ::ms::current($w,padding) [list $pad_left $pad_vertical $pad_right]
                            }
                            4   {
                                set pad_left [::ms::Check_Measure [lindex $value 0] invalid]
                                switch -- $pad_left {
                                    invalid { continue }
                                }

                                set pad_top [::ms::Check_Measure [lindex $value 1] invalid]
                                switch -- $pad_top {
                                    invalid { continue }
                                }

                                set pad_right [::ms::Check_Measure [lindex $value 2] invalid]
                                switch -- $pad_right {
                                    invalid { continue }
                                }

                                set pad_bottom [::ms::Check_Measure [lindex $value 3] invalid]
                                switch -- $pad_bottom {
                                    invalid { continue }
                                }

                                set ::ms::current($w,padding) [list $pad_left $pad_top $pad_right $pad_bottom]
                            }
                            default { continue }
                        }

                        set ::ms::managed_by($w,padding) developer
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
                    -shellbackground {
                        set value [::ms::Check_Color $value invalid]
                        switch -- $value {
                            invalid { continue }
                        }

                        set ::ms::current($w,shellbackground)    $value
                        set ::ms::managed_by($w,shellbackground) developer
                    }
                    -state {}
                    -style {
                        if { $value in $::ms::style($::ms::theme) } {
                            # Check if exists a layout for the style provided.
                            # If not, create one by mirroring the current theme 'TFrame' layout.
                            if { $value ni $::ms::layouts($::ms::theme) } {
                                _ttk_style layout $value [_ttk_style layout TFrame]
                            }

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
                    -tile {
                        switch -nocase -- $value {
                            0        -
                            no       -
                            off      -
                            false    -
                            disabled { set ::ms::current($w,tile) 0 }
                            1        -
                            yes      -
                            on       -
                            true     -
                            enabled  { set ::ms::current($w,tile) 1 }
                        }
                    }
                    -visual {
                        set value [string tolower $value]

                        # Check if it's the empty string.
                        switch -- $value {
                            ""  {
                                set ::ms::current($w,visual) ""
                                continue
                            }
                        }

                        # Check if it's the word 'default'.
                        if { $value eq "default" } {
                            set ::ms::current($w,visual) default
                            continue
                        }

                        # Check if it's an integer.
                        switch -- [string is integer -strict $value] {
                            1   {
                                set ::ms::current($w,visual) $value
                                continue
                            }
                        }

                        # Check if it's a class name with depth.
                        switch -- [llength $value] {
                            2   {
                                # Check the class name.
                                switch -- [lindex $value 0] {
                                    directcolor -
                                    grayscale   -
                                    greyscale   -
                                    pseudocolor -
                                    staticcolor -
                                    staticgray  -
                                    staticgrey  -
                                    truecolor   {
                                        # Check the depth.
                                        switch -- [lindex $value 1] {
                                            1   -
                                            2   -
                                            4   -
                                            8   -
                                            16  -
                                            32  -
                                            64  {
                                                set ::ms::current($w,visual) $value
                                                continue
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                    -width {
                        set value [::ms::Check_Measure $value invalid]
                        switch -- $value {
                            invalid { continue }
                        }

                        set ::ms::current($w,width) $value
                    }
                    -xscrollincrement {
                        switch -- [string is integer -strict $value] {
                            1   { set ::ms::current($w,xscrollincrement) $value }
                        }
                    }
                    -yscrollincrement {
                        switch -- [string is integer -strict $value] {
                            1   { set ::ms::current($w,yscrollincrement) $value }
                        }
                    }
                }
            }

            # Set the default value for each styleable option and if the option is managed by Tk, set also its current value.
            foreach option $::ms::frame(styleable,options) {
                set ::ms::default($w,$option) $::ms::styleopt($::ms::theme,TFrame,$option)

                switch -- $::ms::managed_by($w,$option) {
                    Tk  {
                        switch -- [info exists ::ms::styleopt($::ms::theme,$::ms::current($w,style),$option)] {
                            0   { set ::ms::current($w,$option) $::ms::default($w,$option) }
                            1   { set ::ms::current($w,$option) $::ms::styleopt($::ms::theme,$::ms::current($w,style),$option) }
                        }
                    }
                }
            }

            # Set the internal '-padding' option to always show the horizontal and vertical padding.
            switch -- [llength $::ms::current($w,padding)] {
                1       { set ::ms::data($w,padding) [list $::ms::current($w,padding) $::ms::current($w,padding)] }
                default { set ::ms::data($w,padding) $::ms::current($w,padding) }
            }

            ###############################
            ##                           ##
            ##     CREATE THE WIDGET     ##
            ##                           ##
            ###############################

            # Note: 'backgroundimage', 'borderwidth', 'cursor', 'padding', 'relief' and 'tile' are not allowed to change
            #       if the statespec changes.

            # Check if the widget to create needs to be scrollable or not.
            switch -- $::ms::current($w,scrollable) {
                false {
                    ##########################
                    ##                      ##
                    ##     SIMPLE FRAME     ##
                    ##                      ##
                    ##########################

                    # Set the actual xscrollincrement and yscrollincrement.
                    set ::ms::current($w,xscrollincrement) 0
                    set ::ms::current($w,yscrollincrement) 0

                    ###################
                    ##               ##
                    ##     FRAME     ##
                    ##               ##
                    ###################

                    # background
                    switch -- $::ms::managed_by($w,background) {
                        developer { set background $::ms::current($w,background) }
                        Tk        { set background [_ttk_style lookup $::ms::current($w,style) -background $::ms::data($w,statespec) $::ms::default($w,background)] }
                    }

                    # bordercolor
                    switch -- $::ms::managed_by($w,bordercolor) {
                        developer { set bordercolor $::ms::current($w,bordercolor) }
                        Tk        { set bordercolor [_ttk_style lookup $::ms::current($w,style) -bordercolor $::ms::data($w,statespec) $::ms::default($w,bordercolor)] }
                    }


                    # Set the frame options.
                    set frame_options [list      -background $background \
                                            -backgroundimage $::ms::current($w,backgroundimage) \
                                                -borderwidth $::ms::current($w,borderwidth) \
                                                      -class $::ms::current($w,class) \
                                                   -colormap $::ms::current($w,colormap) \
                                                  -container $::ms::current($w,container) \
                                                     -cursor $::ms::current($w,cursor) \
                                                     -height $::ms::current($w,height) \
                                                       -padx [lindex $::ms::data($w,padding) 0] \
                                                       -pady [lindex $::ms::data($w,padding) 1] \
                                                     -relief $::ms::current($w,relief) \
                                                  -takefocus $::ms::current($w,takefocus) \
                                                       -tile $::ms::current($w,tile) \
                                                     -visual $::ms::current($w,visual) \
                                                      -width $::ms::current($w,width)];

                    # Note: The '-bordercolor' option is not understanded by Tk canvases, but is made available trough
                    #       a carefull use of the '-borderwidth', '-highlightbackground', '-highlightcolor',
                    #       '-highlightthickness' and '-relief' options in a way that make the bordercolor option behave
                    #       like it behaves in other widgets that understands the bordercolor.

                    # Check the 'relief' type.
                    switch -- $::ms::current($w,relief) {
                        flat  -
                        solid {
                            lappend frame_options         -borderwidth 0 \
                                                  -highlightbackground $bordercolor \
                                                       -highlightcolor $bordercolor \
                                                   -highlightthickness $::ms::current($w,borderwidth) \
                                                               -relief flat;
                        }
                        default {
                            lappend frame_options         -borderwidth $::ms::current($w,borderwidth) \
                                                  -highlightbackground $background \
                                                       -highlightcolor $background \
                                                   -highlightthickness 0 \
                                                               -relief $::ms::current($w,relief);
                        }
                    }

                    # Create the widget.
                    _frame $w {*}$frame_options

                    # Set the widget's toplevel.
                    set ::ms::addr($w,toplevel) [_winfo toplevel $w]

                    ######################
                    ##                  ##
                    ##     BINDINGS     ##
                    ##                  ##
                    ######################

                    # Set the new bindtags for the widget.
                    switch -- $::ms::current($w,class) {
                        TFrame  { _bindtags $w [list $w _Simple_Frame TFrame $::ms::addr($w,toplevel) all] }
                        default { _bindtags $w [list $w $::ms::current($w,class) _Simple_Frame TFrame $::ms::addr($w,toplevel) all] }
                    }

                    # Add the simple frame to the related toplevel keyboard pages navigation bindings.
                    ::ms::Enable_Traversal $w

                    #####################
                    ##                 ##
                    ##     CLOSING     ##
                    ##                 ##
                    #####################

                    # Set the widget's real address relative to its short address, 'short_addr'.
                    set ::ms::addr($short_addr,real) $w

                    # Set the widget's short address relative to its real address, 'w'.
                    set ::ms::addr($w,short) $short_addr

                    # Add the widget's short address into the list of all available short addresses.
                    lappend ::ms::addr(shorts) $short_addr

                    # Set the border object (where the 'Enter' and 'Leave' event will happen).
                    set ::ms::addr($w,border) $w

                    # Set the actual widget's real address (the widget that the developer was intended to build).
                    set ::ms::addr($w,widget) $w
                }
                true {
                    ##############################
                    ##                          ##
                    ##     SCROLLABLE FRAME     ##
                    ##                          ##
                    ##############################

                    # Set the default height and width.
                    set ::ms::default($w,height) 500
                    set ::ms::default($w,width)  500

                    # Check if the height provided is zero.
                    switch -- $::ms::current($w,height) {
                        0   { set ::ms::current($w,height) $::ms::default($w,height) }
                    }

                    # Check if the width provided is zero.
                    switch -- $::ms::current($w,width) {
                        0   { set ::ms::current($w,width) $::ms::default($w,width) }
                    }

                    # Convert the current height and width in pixels.
                    set height [::ms::Convert_Measure $::ms::current($w,height) "" $::ms::default($w,height)]
                    set width  [::ms::Convert_Measure $::ms::current($w,width)  "" $::ms::default($w,width)]

                    set ::ms::data($w,height)    $height
                    set ::ms::data($w,reqheight) $height
                    set ::ms::data($w,width)     $width
                    set ::ms::data($w,reqwidth)  $width

                    # Reset the backgroundimage, colormap, container, tile and visual option to their default values.
                    set ::ms::current($w,backgroundimage) $::ms::default($w,backgroundimage)
                    set ::ms::current($w,colormap)        $::ms::default($w,colormap)
                    set ::ms::current($w,container)       $::ms::default($w,container)
                    set ::ms::current($w,visual)          $::ms::default($w,visual)
                    set ::ms::current($w,tile)            $::ms::default($w,tile)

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

                    ####################
                    ##                ##
                    ##     BORDER     ##
                    ##                ##
                    ####################

                    # Set the border object style name.
                    set ::ms::style($w,border) [string cat "_bg=" $::ms::current($w,background) \
                                                           "_bc=" $::ms::current($w,bordercolor) \
                                                           "_dc=" $::ms::current($w,darkcolor) \
                                                           "_lc=" $::ms::current($w,lightcolor) \
                                                           ".TFrame"];

                    # If needed, create the border object style name.
                    if { $::ms::style($w,border) ni $::ms::style($::ms::theme,created_by_mustang) } {
                        _ttk_style configure $::ms::style($w,border)  -background $::ms::current($w,background) \
                                                                     -bordercolor $::ms::current($w,bordercolor) \
                                                                       -darkcolor $::ms::current($w,darkcolor) \
                                                                      -lightcolor $::ms::current($w,lightcolor);

                        # Add the border object style name to the theme styles list created by mustang.
                        lappend ::ms::style($::ms::theme,created_by_mustang) $::ms::style($w,border)
                    }

                    # Initialize the border object mapping.
                    set mapping [list ]

                    # background
                    switch -- $::ms::managed_by($w,background) {
                        developer { lappend mapping -background [list pressed $::ms::current($w,background)] }
                        Tk  {
                            # Check if a 'background' mapping exists for '::ms::current($w,style)'.
                            switch -- [info exists ::ms::stylemap($::ms::theme,$::ms::current($w,style),background)] {
                                1   { lappend mapping -background $::ms::stylemap($::ms::theme,$::ms::current($w,style),background) }
                            }
                        }
                    }

                    # bordercolor
                    switch -- $::ms::managed_by($w,bordercolor) {
                        developer { lappend mapping -bordercolor [list pressed $::ms::current($w,bordercolor)] }
                        Tk  {
                            # Check if a 'bordercolor' mapping exists for '::ms::current($w,style)'.
                            switch -- [info exists ::ms::stylemap($::ms::theme,$::ms::current($w,style),bordercolor)] {
                                1   { lappend mapping -bordercolor $::ms::stylemap($::ms::theme,$::ms::current($w,style),bordercolor) }
                            }
                        }
                    }

                    # darkcolor
                    switch -- $::ms::managed_by($w,darkcolor) {
                        developer { lappend mapping -darkcolor [list pressed $::ms::current($w,darkcolor)] }
                        Tk  {
                            # Check if a 'darkcolor' mapping exists for '::ms::current($w,style)'.
                            switch -- [info exists ::ms::stylemap($::ms::theme,$::ms::current($w,style),darkcolor)] {
                                1   { lappend mapping -darkcolor $::ms::stylemap($::ms::theme,$::ms::current($w,style),darkcolor) }
                            }
                        }
                    }

                    # lightcolor
                    switch -- $::ms::managed_by($w,lightcolor) {
                        developer { lappend mapping -lightcolor [list pressed $::ms::current($w,lightcolor)] }
                        Tk  {
                            # Check if a 'lightcolor' mapping exists for '::ms::current($w,style)'.
                            switch -- [info exists ::ms::stylemap($::ms::theme,$::ms::current($w,style),lightcolor)] {
                                1   { lappend mapping -lightcolor $::ms::stylemap($::ms::theme,$::ms::current($w,style),lightcolor) }
                            }
                        }
                    }

                    # If needed, create the border object mapping.
                    if { $mapping ni $::ms::stylemap($::ms::theme,created_by_mustang) } {
                        _ttk_style map $::ms::style($w,border) {*}$mapping

                        # Add the border object mapping to the stylemap list containing all the mappings
                        # created by mustang for the current theme.
                        lappend ::ms::stylemap($::ms::theme,created_by_mustang) $mapping
                    }

                    # Create the border object.
                    _ttk_frame $w.border -borderwidth $::ms::current($w,borderwidth) \
                                               -class TFrame \
                                              -cursor arrow \
                                              -height 0 \
                                             -padding 0 \
                                              -relief $::ms::current($w,relief) \
                                               -style $::ms::style($w,border) \
                                           -takefocus 0 \
                                               -width 0;

                    # Grid the border object.
                    _grid $w.border -column 0 \
                                      -padx 0 \
                                      -pady 0 \
                                       -row 0 \
                                    -sticky nesw;

                    ##################################
                    ##                              ##
                    ##     VIEWPORT AND CONTENT     ##
                    ##                              ##
                    ##################################

                    # Note: The viewport and the content objects will have the same style, '::ms::style($w,content)'.

                    # Set the content and viewport objects style name.
                    set ::ms::style($w,content) [string cat "_bg=" $::ms::current($w,background) \
                                                            "." $::ms::current($w,style)];

                    # If needed, create the content and viewport objects style name.
                    if { $::ms::style($w,content) ni $::ms::style($::ms::theme,created_by_mustang) } {
                        _ttk_style configure $::ms::style($w,content) -background $::ms::current($w,background)

                        # Add the content and viewport objects style name to the theme styles list created by mustang.
                        lappend ::ms::style($::ms::theme,created_by_mustang) $::ms::style($w,content)
                    }

                    # Initialize the content and viewport objects mapping.
                    set mapping [list ]

                    # background
                    switch -- $::ms::managed_by($w,background) {
                        developer { lappend mapping -background [list pressed $::ms::current($w,background)] }
                        Tk  {
                            # Check if a 'background' mapping exists for '::ms::current($w,style)'.
                            switch -- [info exists ::ms::stylemap($::ms::theme,$::ms::current($w,style),background)] {
                                1   { lappend mapping -background $::ms::stylemap($::ms::theme,$::ms::current($w,style),background) }
                            }
                        }
                    }

                    # If needed, create the content and viewport objects mapping.
                    if { $mapping ni $::ms::stylemap($::ms::theme,created_by_mustang) } {
                        _ttk_style map $::ms::style($w,content) {*}$mapping

                        # Add the content and viewport objects mapping to the stylemap list containing all the mappings
                        # created by mustang for the current theme.
                        lappend ::ms::stylemap($::ms::theme,created_by_mustang) $mapping
                    }

                    # Create the viewport object.
                    _ttk_frame $w.border.viewport -borderwidth 0 \
                                                        -class TFrame \
                                                       -cursor $::ms::current($w,cursor) \
                                                       -height $::ms::data($w,height) \
                                                      -padding 0 \
                                                       -relief flat \
                                                        -style $::ms::style($w,content) \
                                                    -takefocus 0 \
                                                        -width $::ms::data($w,width);

                    # Pack the viewport object.
                    _pack $w.border.viewport -anchor nw \
                                             -expand true \
                                               -fill both \
                                               -padx 0 \
                                               -pady 0 \
                                               -side top;

                    # Create the content object.
                    _ttk_frame $w.border.viewport.content -borderwidth 0 \
                                                                -class $::ms::current($w,class) \
                                                               -cursor $::ms::current($w,cursor) \
                                                               -height $::ms::data($w,height) \
                                                              -padding $::ms::current($w,padding) \
                                                               -relief flat \
                                                                -style $::ms::style($w,content) \
                                                            -takefocus $::ms::current($w,takefocus) \
                                                                -width $::ms::data($w,width);

                    # Place the content object.
                    _place $w.border.viewport.content     -anchor nw \
                                                      -bordermode outside \
                                                              -in $w.border.viewport \
                                                       -relheight 1.0 \
                                                        -relwidth 1.0 \
                                                            -relx 0 \
                                                            -rely 0;

                    # Note: The widget's content is placed by the 'place' geometry manager.
                    #       The reasons around the 'place' choice is to intercepts any widget's dimensions
                    #       changes or scrolls upon it.

                    ########################
                    ##                    ##
                    ##     SCROLLBARS     ##
                    ##                    ##
                    ########################

                    # Create the horizontal scrollbar address.
                    _ttk_scrollbar $w.x     -class TScrollbar \
                                          -command "" \
                                           -cursor arrow \
                                           -orient horizontal \
                                            -style TScrollbar \
                                        -takefocus 0;

                    # Create the vertical scrollbar address.
                    _ttk_scrollbar $w.y     -class TScrollbar \
                                          -command "" \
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

                    # Set the new bindtags for the hull object.
                    _bindtags $w [list $w _Hull_Frame TFrame $::ms::addr($w,toplevel) all]

                    # Set the new bindtags for the border object.
                    _bindtags $w.border [list $w.border _Border_Frame TFrame $::ms::addr($w,toplevel) all]

                    # Set the new bindtags for the viewport object.
                    _bindtags $w.border.viewport [list $w.border.viewport _Viewport_Frame TFrame $::ms::addr($w,toplevel) all]

                    # Set the new bindtags for the content object.
                    switch -- $::ms::current($w,class) {
                        TFrame  { _bindtags $w.border.viewport.content [list $w.border.viewport.content _Scrollable_Frame TFrame $::ms::addr($w,toplevel) all] }
                        default { _bindtags $w.border.viewport.content [list $w.border.viewport.content $::ms::current($w,class) _Scrollable_Frame TFrame $::ms::addr($w,toplevel) all] }
                    }

                    # Set the new bindtags for the horizontal and vertical scrollbar objects.
                    _bindtags $w.x [list $w.x _X_Scrollbar_Frame TScrollbar $::ms::addr($w,toplevel) all]
                    _bindtags $w.y [list $w.y _Y_Scrollbar_Frame TScrollbar $::ms::addr($w,toplevel) all]

                    # Set the new bindtags for the fake horizontal and vertical scrollbar objects.
                    _bindtags $w.fake_x [list $w.fake_x _X_Fake_Scrollbar_Frame TFrame $::ms::addr($w,toplevel) all]
                    _bindtags $w.fake_y [list $w.fake_y _Y_Fake_Scrollbar_Frame TFrame $::ms::addr($w,toplevel) all]

                    # Add the scrollable frame to the related toplevel keyboard pages navigation bindings.
                    ::ms::Enable_Traversal $w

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

                    # Set the widget's short addresses relative to its real address, 'w'.
                    # They will all point to the widget's hull object short address.
                    set ::ms::addr($w,short)                         $short_addr
                    set ::ms::addr($w.border,short)                  $short_addr
                    set ::ms::addr($w.border.viewport,short)         $short_addr
                    set ::ms::addr($w.border.viewport.content,short) $short_addr
                    set ::ms::addr($w.fake_x,short)                  $short_addr
                    set ::ms::addr($w.fake_y,short)                  $short_addr
                    set ::ms::addr($w.x,short)                       $short_addr
                    set ::ms::addr($w.y,short)                       $short_addr

                    # Add the widget's short address into the list of all available short addresses.
                    lappend ::ms::addr(shorts) $short_addr

                    # Set the border object (where the 'Enter' and 'Leave' event will happen).
                    set ::ms::addr($w,border) $w.border

                    # Set the actual widget's real address (the widget that the developer was intended to build).
                    set ::ms::addr($w,widget) $w.border.viewport.content

                    # Add the widget's real address to the megawidget addresses list.
                    lappend ::ms::addr(megawidgets) $w

                    # Add the widget's real address to the megawidget container addresses list.
                    lappend ::ms::addr(megawidgets,containers) $w

                    # Add the widget's real address to the scrollable megawidget addresses list.
                    lappend ::ms::addr(megawidgets,scrollable) $w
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
            lappend ::ms::data($w,token) [interp alias {} $w {} ::ms::frame::Pathname_Cmd $w]

            # If needed, create an alias for the widget's short address pathcommand.
            if { $short_addr ne $w } {
                lappend ::ms::data($w,token) [interp alias {} $short_addr {} ::ms::frame::Pathname_Cmd $w]
            }

            # Add the widget's real address to the frame widgets real address list.
            lappend ::ms::addr(frame,classtype) $w

            # If needed, add '::ms::current($w,class)' to the available class list.
            if { $::ms::current($w,class) ni $::ms::data(classes) } {
                lappend ::ms::data(classes) $::ms::current($w,class)
            }

            # Add the widget's real address to the class list that contains all the available real address
            # with class '::ms::current($w,class)'.
            lappend ::ms::class($::ms::current($w,class),addrs) $w

            # Add the widget's real address to the style list that contains all the frame classtype real address
            # with style '::ms::current($w,style)'.
            lappend ::ms::style($::ms::current($w,style),frame,addrs) $w

            # If needed, add '::ms::current($w,style)' to the style list that contains all the available styles
            # for the frame classtype.
            if { $::ms::current($w,style) ni $::ms::style(frame,classtype) } {
                lappend ::ms::style(frame,classtype) $::ms::current($w,style)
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
proc ::ms::frame::Pathname_Cmd { w cmd args } {
    # Get the caller information.
    set caller_info [info frame -1]

    # Synopsis:
    #
    # *window* **cget** *option*
    # *window* **configure** ?*option*? ?*value*? ?*option* *value*? ... ?*option* *value*?
    # *window* **identify** ?**element**? *x* *y*
    # *window* **instate** *statespec* ?*script*?
    # *window* **see** *widget*
    # *window* **state** ?*statespec*?
    # *window* **style**
    # *window* **xview**
    # *window* **xview** **moveto** *fraction*
    # *window* **xview** **scroll** *number* *what*
    # *window* **yview**
    # *window* **yview** **moveto** *fraction*
    # *window* **yview** **scroll** *number* *what*

    # Check the command provided.
    switch -- $cmd {
        cget {
            # Synopsis:
            #
            # *window* **cget** *option*
            switch -- [llength $args] {
                1   {
                    set option [string range $args 1 end]

                    # Check the 'option' provided.
                    if { ($option in $::ms::frame(non_styleable,options)) || ($option in $::ms::frame(styleable,options)) } {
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
                    foreach option $::ms::frame(non_styleable,options) {
                        lappend result [list $option $::ms::default($w,$option) $::ms::current($w,$option)]
                    }

                    # 'styleable' options.
                    foreach option $::ms::frame(styleable,options) {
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
                    if { ($option in $::ms::frame(non_styleable,options)) || ($option in $::ms::frame(styleable,options)) } {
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
                            # Note: The widget's new dimensions will be updated only if they phisically change
                            #       after the configure command was issued.
                            #
                            #       Their registration (if any) is done in the '::ms::frame::Configure' event procedure.
                            set ::ms::temp($w,height) $::ms::current($w,height)
                            set ::ms::temp($w,width)  $::ms::current($w,width)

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
                                    -background {
                                        set value [::ms::Check_Color $value invalid]
                                        switch -- $value {
                                            invalid { continue }
                                        }

                                        set ::ms::current($w,background)    $value
                                        set ::ms::managed_by($w,background) developer
                                    }
                                    -backgroundimage {
                                        if { ($value eq "") || ($value in [image names]) } {
                                            set ::ms::current($w,backgroundimage)    $value
                                            set ::ms::managed_by($w,backgroundimage) developer
                                        }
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
                                    -cmenu {
                                        set value [string trim $value]
                                        if { ($value eq "") || ($value in $::ms::addr(menu)) } {
                                            set ::ms::current($w,cmenu) $value
                                        }
                                    }
                                    -colormap  -
                                    -container {}
                                    -cursor {
                                        set value [string tolower $value]
                                        if { ($value eq "") || ($value in $::ms::machine(os,cursors)) } {
                                            set ::ms::current($w,cursor)    $value
                                            set ::ms::managed_by($w,cursor) developer
                                        }
                                    }
                                    -darkcolor {
                                        set value [::ms::Check_Color $value invalid]
                                        switch -- $value {
                                            invalid { continue }
                                        }

                                        set ::ms::current($w,darkcolor)    $value
                                        set ::ms::managed_by($w,darkcolor) developer
                                    }
                                    -height {
                                        set value [::ms::Check_Measure $value invalid]
                                        switch -- $value {
                                            invalid { continue }
                                            default {
                                                # Check if the widget is scrollable or not.
                                                switch -- $::ms::current($w,scrollable) {
                                                    true {
                                                        switch -- $value {
                                                            0   { continue }
                                                        }
                                                    }
                                                }

                                                set ::ms::temp($w,height) $value
                                            }
                                        }
                                    }
                                    -lightcolor {
                                        set value [::ms::Check_Color $value invalid]
                                        switch -- $value {
                                            invalid { continue }
                                        }

                                        set ::ms::current($w,lightcolor)    $value
                                        set ::ms::managed_by($w,lightcolor) developer
                                    }
                                    -padding {
                                        switch -- [llength $value] {
                                            1   {
                                                set value [::ms::Check_Measure $value invalid]
                                                switch -- $value {
                                                    invalid { continue }
                                                }

                                                set ::ms::current($w,padding) [list $value]
                                            }
                                            2   {
                                                set pad_horizontal [::ms::Check_Measure [lindex $value 0] invalid]
                                                switch -- $pad_horizontal {
                                                    invalid { continue }
                                                }

                                                set pad_vertical [::ms::Check_Measure [lindex $value 1] invalid]
                                                switch -- $pad_vertical {
                                                    invalid { continue }
                                                }

                                                set ::ms::current($w,padding) [list $pad_horizontal $pad_vertical]
                                            }
                                            3   {
                                                set pad_left [::ms::Check_Measure [lindex $value 0] invalid]
                                                switch -- $pad_left {
                                                    invalid { continue }
                                                }

                                                set pad_vertical [::ms::Check_Measure [lindex $value 1] invalid]
                                                switch -- $pad_vertical {
                                                    invalid { continue }
                                                }

                                                set pad_right [::ms::Check_Measure [lindex $value 2] invalid]
                                                switch -- $pad_right {
                                                    invalid { continue }
                                                }

                                                set ::ms::current($w,padding) [list $pad_left $pad_vertical $pad_right]
                                            }
                                            4   {
                                                set pad_left [::ms::Check_Measure [lindex $value 0] invalid]
                                                switch -- $pad_left {
                                                    invalid { continue }
                                                }

                                                set pad_top [::ms::Check_Measure [lindex $value 1] invalid]
                                                switch -- $pad_top {
                                                    invalid { continue }
                                                }

                                                set pad_right [::ms::Check_Measure [lindex $value 2] invalid]
                                                switch -- $pad_right {
                                                    invalid { continue }
                                                }

                                                set pad_bottom [::ms::Check_Measure [lindex $value 3] invalid]
                                                switch -- $pad_bottom {
                                                    invalid { continue }
                                                }

                                                set ::ms::current($w,padding) [list $pad_left $pad_top $pad_right $pad_bottom]
                                            }
                                            default { continue }
                                        }

                                        set ::ms::managed_by($w,padding) developer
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
                                    -scrollable {}
                                    -shellbackground {
                                        set value [::ms::Check_Color $value invalid]
                                        switch -- $value {
                                            invalid { continue }
                                        }

                                        set ::ms::current($w,shellbackground)    $value
                                        set ::ms::managed_by($w,shellbackground) developer
                                    }
                                    -state {}
                                    -style {
                                        if { $value in $::ms::style($::ms::theme) } {
                                            # Check if exists a layout for the style provided.
                                            # If not, create one by mirroring the current theme 'TFrame' layout.
                                            if { $value ni $::ms::layouts($::ms::theme) } {
                                                _ttk_style layout $value [_ttk_style layout TFrame]
                                            }

                                            # Remove the widget's real address from the style list that contains all the frame classtype real addresses
                                            # with style '::ms::current($w,style)'.
                                            set index [lsearch -exact $::ms::style($::ms::current($w,style),frame,addrs) $w]
                                            switch -- $index {
                                                -1      {}
                                                default { set ::ms::style($::ms::current($w,style),frame,addrs) [lremove $::ms::style($::ms::current($w,style),frame,addrs) $index] }
                                            }

                                            # Add the widget's real address to the address list that contains all the widgets addresses with style 'value'.
                                            lappend ::ms::style($value,frame,addrs) $w

                                            # If needed, remove the '::ms::current($w,style)' from the style list that contains all the available styles
                                            # for the frame classtype.
                                            switch -- [llength $::ms::style($::ms::current($w,style),frame,addrs)] {
                                                0   {
                                                    set index [lsearch -exact $::ms::style(frame,classtype) $::ms::current($w,style)]
                                                    switch -- $index {
                                                        -1      {}
                                                        default { set ::ms::style(frame,classtype) [lremove $::ms::style(frame,classtype) $index] }
                                                    }
                                                }
                                            }

                                            # If needed, add 'value' to the available styles for the frame classtype.
                                            if { $value ni $::ms::style(frame,classtype) } {
                                                lappend ::ms::style(frame,classtype) $value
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
                                    -tile {
                                        switch -nocase -- $value {
                                            0        -
                                            no       -
                                            off      -
                                            false    -
                                            disabled { set ::ms::current($w,tile) 0 }
                                            1        -
                                            yes      -
                                            on       -
                                            true     -
                                            enabled  { set ::ms::current($w,tile) 1 }
                                        }
                                    }
                                    -visual {}
                                    -width {
                                        set value [::ms::Check_Measure $value invalid]
                                        switch -- $value {
                                            invalid { continue }
                                            default {
                                                # Check if the widget is scrollable or not.
                                                switch -- $::ms::current($w,scrollable) {
                                                    true {
                                                        switch -- $value {
                                                            0   { continue }
                                                        }
                                                    }
                                                }

                                                set ::ms::temp($w,width) $value
                                            }
                                        }
                                    }
                                    -xscrollincrement {
                                        # Check if the widget is scrollable or not.
                                        switch -- $::ms::current($w,scrollable) {
                                            true {
                                                switch -- [string is integer -strict $value] {
                                                    1   { set ::ms::current($w,xscrollincrement) $value }
                                                }
                                            }
                                        }
                                    }
                                    -yscrollincrement {
                                        # Check if the widget is scrollable or not.
                                        switch -- $::ms::current($w,scrollable) {
                                            true {
                                                switch -- [string is integer -strict $value] {
                                                    1   { set ::ms::current($w,yscrollincrement) $value }
                                                }
                                            }
                                        }
                                    }
                                }
                            }

                            # Set the default value for each styleable option and if the option is managed by Tk, set also its current value.
                            foreach option $::ms::frame(styleable,options) {
                                set ::ms::default($w,$option) $::ms::styleopt($::ms::theme,TFrame,$option)

                                switch -- $::ms::managed_by($w,$option) {
                                    Tk  {
                                        switch -- [info exists ::ms::styleopt($::ms::theme,$::ms::current($w,style),$option)] {
                                            0   { set ::ms::current($w,$option) $::ms::default($w,$option) }
                                            1   { set ::ms::current($w,$option) $::ms::styleopt($::ms::theme,$::ms::current($w,style),$option) }
                                        }
                                    }
                                }
                            }

                            # Set the internal '-padding' option to always show the horizontal and vertical padding.
                            switch -- [llength $::ms::current($w,padding)] {
                                1       { set ::ms::data($w,padding) [list $::ms::current($w,padding) $::ms::current($w,padding)] }
                                default { set ::ms::data($w,padding) $::ms::current($w,padding) }
                            }

                            ##################################
                            ##                              ##
                            ##     CONFIGURE THE WIDGET     ##
                            ##                              ##
                            ##################################

                            # Note: 'backgroundimage', 'borderwidth', 'cursor', 'padding', 'relief' and 'tile' are not allowed to change
                            #       if the statespec changes.

                            # Check if the widget is scrollable or not.
                            switch -- $::ms::current($w,scrollable) {
                                false {
                                    ##########################
                                    ##                      ##
                                    ##     SIMPLE FRAME     ##
                                    ##                      ##
                                    ##########################

                                    ###################
                                    ##               ##
                                    ##     FRAME     ##
                                    ##               ##
                                    ###################

                                    # background
                                    switch -- $::ms::managed_by($w,background) {
                                        developer { set background $::ms::current($w,background) }
                                        Tk        { set background [_ttk_style lookup $::ms::current($w,style) -background $::ms::data($w,statespec) $::ms::default($w,background)] }
                                    }

                                    # bordercolor
                                    switch -- $::ms::managed_by($w,bordercolor) {
                                        developer { set bordercolor $::ms::current($w,bordercolor) }
                                        Tk        { set bordercolor [_ttk_style lookup $::ms::current($w,style) -bordercolor $::ms::data($w,statespec) $::ms::default($w,bordercolor)] }
                                    }


                                    # Set the frame options.
                                    set frame_options [list      -background $background \
                                                            -backgroundimage $::ms::current($w,backgroundimage) \
                                                                -borderwidth $::ms::current($w,borderwidth) \
                                                                     -cursor $::ms::current($w,cursor) \
                                                                     -height $::ms::current($w,height) \
                                                                       -padx [lindex $::ms::data($w,padding) 0] \
                                                                       -pady [lindex $::ms::data($w,padding) 1] \
                                                                     -relief $::ms::current($w,relief) \
                                                                  -takefocus $::ms::current($w,takefocus) \
                                                                       -tile $::ms::current($w,tile) \
                                                                      -width $::ms::current($w,width)];

                                    # Note: The '-bordercolor' option is not understanded by Tk canvases, but is made available trough
                                    #       a carefull use of the '-borderwidth', '-highlightbackground', '-highlightcolor',
                                    #       '-highlightthickness' and '-relief' options in a way that make the bordercolor option behave
                                    #       like it behaves in other widgets that understands the bordercolor.

                                    # Check the 'relief' type.
                                    switch -- $::ms::current($w,relief) {
                                        flat  -
                                        solid {
                                            lappend frame_options         -borderwidth 0 \
                                                                  -highlightbackground $bordercolor \
                                                                       -highlightcolor $bordercolor \
                                                                   -highlightthickness $::ms::current($w,borderwidth) \
                                                                               -relief flat;
                                        }
                                        default {
                                            lappend frame_options         -borderwidth $::ms::current($w,borderwidth) \
                                                                  -highlightbackground $background \
                                                                       -highlightcolor $background \
                                                                   -highlightthickness 0 \
                                                                               -relief $::ms::current($w,relief);
                                        }
                                    }

                                    # Apply the changes.
                                    interp invokehidden {} $w configure {*}$frame_options
                                }
                                true {
                                    ##############################
                                    ##                          ##
                                    ##     SCROLLABLE FRAME     ##
                                    ##                          ##
                                    ##############################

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

                                    ####################
                                    ##                ##
                                    ##     BORDER     ##
                                    ##                ##
                                    ####################

                                    # Set the border object style name.
                                    set ::ms::style($w,border) [string cat "_bg=" $::ms::current($w,background) \
                                                                           "_bc=" $::ms::current($w,bordercolor) \
                                                                           "_dc=" $::ms::current($w,darkcolor) \
                                                                           "_lc=" $::ms::current($w,lightcolor) \
                                                                           ".TFrame"];

                                    # If needed, create the border object style name.
                                    if { $::ms::style($w,border) ni $::ms::style($::ms::theme,created_by_mustang) } {
                                        _ttk_style configure $::ms::style($w,border)  -background $::ms::current($w,background) \
                                                                                     -bordercolor $::ms::current($w,bordercolor) \
                                                                                       -darkcolor $::ms::current($w,darkcolor) \
                                                                                      -lightcolor $::ms::current($w,lightcolor);

                                        # Add the border object style name to the theme styles list created by mustang.
                                        lappend ::ms::style($::ms::theme,created_by_mustang) $::ms::style($w,border)
                                    }

                                    # Initialize the border object mapping.
                                    set mapping [list ]

                                    # background
                                    switch -- $::ms::managed_by($w,background) {
                                        developer { lappend mapping -background [list pressed $::ms::current($w,background)] }
                                        Tk  {
                                            # Check if a 'background' mapping exists for '::ms::current($w,style)'.
                                            switch -- [info exists ::ms::stylemap($::ms::theme,$::ms::current($w,style),background)] {
                                                1   { lappend mapping -background $::ms::stylemap($::ms::theme,$::ms::current($w,style),background) }
                                            }
                                        }
                                    }

                                    # bordercolor
                                    switch -- $::ms::managed_by($w,bordercolor) {
                                        developer { lappend mapping -bordercolor [list pressed $::ms::current($w,bordercolor)] }
                                        Tk  {
                                            # Check if a 'bordercolor' mapping exists for '::ms::current($w,style)'.
                                            switch -- [info exists ::ms::stylemap($::ms::theme,$::ms::current($w,style),bordercolor)] {
                                                1   { lappend mapping -bordercolor $::ms::stylemap($::ms::theme,$::ms::current($w,style),bordercolor) }
                                            }
                                        }
                                    }

                                    # darkcolor
                                    switch -- $::ms::managed_by($w,darkcolor) {
                                        developer { lappend mapping -darkcolor [list pressed $::ms::current($w,darkcolor)] }
                                        Tk  {
                                            # Check if a 'darkcolor' mapping exists for '::ms::current($w,style)'.
                                            switch -- [info exists ::ms::stylemap($::ms::theme,$::ms::current($w,style),darkcolor)] {
                                                1   { lappend mapping -darkcolor $::ms::stylemap($::ms::theme,$::ms::current($w,style),darkcolor) }
                                            }
                                        }
                                    }

                                    # lightcolor
                                    switch -- $::ms::managed_by($w,lightcolor) {
                                        developer { lappend mapping -lightcolor [list pressed $::ms::current($w,lightcolor)] }
                                        Tk  {
                                            # Check if a 'lightcolor' mapping exists for '::ms::current($w,style)'.
                                            switch -- [info exists ::ms::stylemap($::ms::theme,$::ms::current($w,style),lightcolor)] {
                                                1   { lappend mapping -lightcolor $::ms::stylemap($::ms::theme,$::ms::current($w,style),lightcolor) }
                                            }
                                        }
                                    }

                                    # If needed, create the border object mapping.
                                    if { $mapping ni $::ms::stylemap($::ms::theme,created_by_mustang) } {
                                        _ttk_style map $::ms::style($w,border) {*}$mapping

                                        # Add the border object mapping to the stylemap list containing all the mappings
                                        # created by mustang for the current theme.
                                        lappend ::ms::stylemap($::ms::theme,created_by_mustang) $mapping
                                    }

                                    # Apply the changes.
                                    $w.border configure -borderwidth $::ms::current($w,borderwidth) \
                                                             -relief $::ms::current($w,relief) \
                                                              -style $::ms::style($w,border);

                                    ##################################
                                    ##                              ##
                                    ##     VIEWPORT AND CONTENT     ##
                                    ##                              ##
                                    ##################################

                                    # Note: The viewport and the content objects will have the same style, '::ms::style($w,content)'.

                                    # Set the content and viewport objects style name.
                                    set ::ms::style($w,content) [string cat "_bg=" $::ms::current($w,background) \
                                                                            "." $::ms::current($w,style)];

                                    # If needed, create the content and viewport objects style name.
                                    if { $::ms::style($w,content) ni $::ms::style($::ms::theme,created_by_mustang) } {
                                        _ttk_style configure $::ms::style($w,content) -background $::ms::current($w,background)

                                        # Add the content and viewport objects style name to the theme styles list created by mustang.
                                        lappend ::ms::style($::ms::theme,created_by_mustang) $::ms::style($w,content)
                                    }

                                    # Initialize the content and viewport objects mapping.
                                    set mapping [list ]

                                    # background
                                    switch -- $::ms::managed_by($w,background) {
                                        developer { lappend mapping -background [list pressed $::ms::current($w,background)] }
                                        Tk  {
                                            # Check if a 'background' mapping exists for '::ms::current($w,style)'.
                                            switch -- [info exists ::ms::stylemap($::ms::theme,$::ms::current($w,style),background)] {
                                                1   { lappend mapping -background $::ms::stylemap($::ms::theme,$::ms::current($w,style),background) }
                                            }
                                        }
                                    }

                                    # If needed, create the content and viewport objects mapping.
                                    if { $mapping ni $::ms::stylemap($::ms::theme,created_by_mustang) } {
                                        _ttk_style map $::ms::style($w,content) {*}$mapping

                                        # Add the content and viewport objects mapping to the stylemap list containing all the mappings
                                        # created by mustang for the current theme.
                                        lappend ::ms::stylemap($::ms::theme,created_by_mustang) $mapping
                                    }

                                    # Apply the changes.
                                    $w.border.viewport configure -cursor $::ms::current($w,cursor) \
                                                                 -height $::ms::temp($w,height) \
                                                                  -style $::ms::style($w,content) \
                                                                  -width $::ms::temp($w,width);

                                    $w.border.viewport.content configure    -cursor $::ms::current($w,cursor) \
                                                                           -padding $::ms::current($w,padding) \
                                                                             -style $::ms::style($w,content) \
                                                                         -takefocus $::ms::current($w,takefocus);

                                    ########################
                                    ##                    ##
                                    ##     SCROLLBARS     ##
                                    ##                    ##
                                    ########################

                                    # Configure the fake scrollbars.
                                    $w.fake_x configure -style $::ms::style($w,hull)
                                    $w.fake_y configure -style $::ms::style($w,hull)

                                    # Update the scrollbars.
                                    ::ms::frame::Scrollbar_Update $w
                                }
                            }

                            # Note: If width and/or height were provided by the developer, and these values were accepted by Tk,
                            #       then a configure event will be invoked by Tk ('::ms::frame::Configure').
                            #       After this event, their values will be registered.

                            update

                            # Cleaning.
                            unset -nocomplain -- ::ms::temp($w,height) \
                                                 ::ms::temp($w,width);

                            return ""
                        }
                        default { ::ms::Error "Invalid number of arguments." $caller_info }
                    }
                }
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
                false { return "Frame.area" }
                true  {
                    # Get the widget's real address containing the point given by the root coordinates calculated.
                    set widget [_winfo containing -display $w $X $Y]

                    # Execute the command.
                    if { $widget eq $w } {
                        return "Frame.hull"
                    } elseif { $widget eq "$w.x" } {
                        return "Frame.x"
                    } elseif { $widget eq "$w.y" } {
                        return "Frame.y"
                    } else {
                        return "Frame.area"
                    }
                }
            }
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

                    # Check if the widget is scrollable or not.
                    switch -- $::ms::current($w,scrollable) {
                        false {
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
                        true  { return [$w.border.viewport.content instate $statespec] }
                    }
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

                    # Check if the widget is scrollable or not.
                    switch -- $::ms::current($w,scrollable) {
                        false {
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
                        true {
                            # Execute the command.
                            try {
                                $w.border.viewport.content instate $statespec {*}$script
                            } on error {} {
                                ::ms::Error "Invalid script." $caller_info
                            } on ok { result } {
                                return $result
                            }
                        }
                    }
                }
                default { ::ms::Error "Invalid number of arguments." $caller_info }
            }
        }
        see {
            # Synopsis:
            #
            # *window* **see** *widget*

            # Check if the widget is scrollable or not.
            switch -- $::ms::current($w,scrollable) {
                false { return "" }
                true  { set widget $args }
            }

            # Get the 'widget' real address.
            set widget [::ms::Check_Pathname $widget invalid]
            switch -- $widget {
                invalid { return "" }
            }

            # Get the parent address of the widget's real pathname.
            set parent_addr [_winfo parent $widget]
            switch -- $parent_addr {
                ""  { return "" }
            }

            # Start a recursive loop until either we find 'w' as parent (direct or not) of 'widget' or
            # we have no more parents to check for.
            set i 0
            while { $i == 0 } {
                # Check if the parent retrieved is equal to the scrollable frame address provided ('w').
                if { $parent_addr eq $w } {
                    update idletasks

                    set place_options [list ]

                    ##################################
                    ##                              ##
                    ##     HORIZONTAL SCROLLBAR     ##
                    ##                              ##
                    ##################################

                    switch -- $::ms::data($w,scrollx) {
                        on  {
                            # Get the widget's width and horizontal coordinates.
                            set width  [_winfo width $widget]
                            set x1     [_winfo x $widget]
                            set x2     [expr { $x1+$width }]

                            # Set the widget's xview1 and xview2.
                            set xview1 [expr { ($x1*1.0)/$::ms::data($w,reqwidth) }]
                            set xview2 [expr { ($x2*1.0)/$::ms::data($w,reqwidth) }]

                            if { ($xview1 >= $::ms::data($w,xview1)) && ($xview2 <= $::ms::data($w,xview2)) } {
                                # Note: The width of the widget its already entirely visible.
                                #       There will be no movement along the 'X' axis.
                            } else {
                                # Compute the movement along the 'X' axis.
                                if { (($width*1.0)/$::ms::data($w,reqwidth)) < $::ms::data($w,xview_diff) } {
                                    # Note: The width of the widget can be entirely visible.
                                    #       If possible, we will anchor its 'X' center to the 'X' center of the 'viewport' object.
                                    #       The widget will be completely visible along the 'X' axis.

                                    set x_center        [expr { round(floor($x1+($width/2.0))) }]
                                    set xview_center    [expr { ($x_center*1.0)/$::ms::data($w,reqwidth) }]
                                    set half_xview_diff [expr { $::ms::data($w,xview_diff)/2.0 }]

                                    # Compute the new 'viewport' xview1 and xview2.
                                    set ::ms::data($w,xview1) [expr { $xview_center-$half_xview_diff }]
                                    set ::ms::data($w,xview2) [expr { $xview_center+$half_xview_diff }]

                                    if { $::ms::data($w,xview1) < 0 } {
                                        # We are near the left limit of the 'X' axis.
                                        # Change the anchoring to the left of the 'X' axis.
                                        set ::ms::data($w,xview1) 0
                                        set ::ms::data($w,xview2) $::ms::data($w,xview_diff)
                                    } elseif { $::ms::data($w,xview2) > 1.0 } {
                                        # We are near the right limit of the 'X' axis.
                                        # Change the anchoring to the right of the 'X' axis.
                                        set ::ms::data($w,xview1) [expr { 1.0-$::ms::data($w,xview_diff) }]
                                        set ::ms::data($w,xview2) 1.0
                                    }
                                } else {
                                    # Note: The width of the widget cannot be entirely visible.
                                    #       We will anchor its 'X' west to the 'X' west of the 'viewport' object.
                                    #       The widget will be partially visible along the 'X' axis.

                                    # Compute the new 'viewport' xview1 and xview2.
                                    set ::ms::data($w,xview1) [expr { ($x1*1.0)/$::ms::data($w,reqwidth) }]
                                    set ::ms::data($w,xview2) [expr { $::ms::data($w,xview1)+$::ms::data($w,xview_diff) }]
                                }

                                # Compute the content scroll along the 'X' axis.
                                set x [expr { round(floor(-$::ms::data($w,xview1)*$::ms::data($w,reqwidth))) }]

                                # Horizontal scroll stopper.
                                set x_limit [expr { round(floor(($::ms::data($w,reqwidth)-($::ms::data($w,reqwidth)*$::ms::data($w,xview_diff)))*-1.0)) }]
                                if { $x < $x_limit } {
                                    set x $x_limit
                                }

                                # Register the 'content' object place 'x' coordinate to enforce.
                                lappend place_options -x $x

                                # Update the horizontal scrollbar thumb position.
                                $w.x set $::ms::data($w,xview1) $::ms::data($w,xview2)
                            }
                        }
                    }

                    ################################
                    ##                            ##
                    ##     VERTICAL SCROLLBAR     ##
                    ##                            ##
                    ################################

                    switch -- $::ms::data($w,scrolly) {
                        on  {
                            # Get the widget's height and vertical coordinates.
                            set height [_winfo height $widget]
                            set y1     [_winfo y $widget]
                            set y2     [expr { $y1+$height }]

                            # Set the widget's yview1 and yview2.
                            set yview1 [expr { ($y1*1.0)/$::ms::data($w,reqheight) }]
                            set yview2 [expr { ($y2*1.0)/$::ms::data($w,reqheight) }]

                            if { ($yview1 >= $::ms::data($w,yview1)) && ($yview2 <= $::ms::data($w,yview2)) } {
                                # Note: The height of the widget its already entirely visible.
                                #       There will be no movement along the 'Y' axis.
                            } else {
                                # Compute the movement along the 'Y' axis.
                                if { (($height*1.0)/$::ms::data($w,reqheight)) < $::ms::data($w,yview_diff) } {
                                    # Note: The height of the widget can be entirely visible.
                                    #       If possible, we will anchor its 'Y' center to the 'Y' center of the 'viewport' object.
                                    #       The widget will be completely visible along the 'Y' axis.

                                    set y_center        [expr { round(floor($y1+($height/2.0))) }]
                                    set yview_center    [expr { ($y_center*1.0)/$::ms::data($w,reqheight) }]
                                    set half_yview_diff [expr { $::ms::data($w,yview_diff)/2.0 }]

                                    # Compute the new 'viewport' yview1 and yview2.
                                    set ::ms::data($w,yview1) [expr { $yview_center-$half_yview_diff }]
                                    set ::ms::data($w,yview2) [expr { $yview_center+$half_yview_diff }]

                                    if { $::ms::data($w,yview1) < 0 } {
                                        # We are near the upper limit of the 'Y' axis.
                                        # Change the anchoring to the top of the 'Y' axis.
                                        set ::ms::data($w,yview1) 0
                                        set ::ms::data($w,yview2) $::ms::data($w,yview_diff)
                                    } elseif { $::ms::data($w,yview2) > 1.0 } {
                                        # We are near the lower limit of the 'Y' axis.
                                        # Change the anchoring to the bottom of the 'Y' axis.
                                        set ::ms::data($w,yview1) [expr { 1.0-$::ms::data($w,yview_diff) }]
                                        set ::ms::data($w,yview2) 1.0
                                    }
                                } else {
                                    # Note: The height of the widget cannot be entirely visible.
                                    #       We will anchor its 'Y' north to the 'Y' north of the 'viewport' object.
                                    #       The widget will be partially visible along the 'Y' axis.

                                    # Compute the new 'viewport' yview1 and yview2.
                                    set ::ms::data($w,yview1) [expr { ($y1*1.0)/$::ms::data($w,reqheight) }]
                                    set ::ms::data($w,yview2) [expr { $::ms::data($w,yview1)+$::ms::data($w,yview_diff) }]
                                }

                                # Compute the content scroll along the 'Y' axis.
                                set y [expr { round(floor(-$::ms::data($w,yview1)*$::ms::data($w,reqheight))) }]

                                # Vertical scroll stopper.
                                set y_limit [expr { round(floor(($::ms::data($w,reqheight)-($::ms::data($w,reqheight)*$::ms::data($w,yview_diff)))*-1.0)) }]
                                if { $y < $y_limit } {
                                    set y $y_limit
                                }

                                # Register the 'content' object place 'y' coordinate to enforce.
                                lappend place_options -y $y

                                # Update the vertical scrollbar thumb position.
                                $w.y set $::ms::data($w,yview1) $::ms::data($w,yview2)
                            }
                        }
                    }

                    # Scroll the 'content' object of the scrollablle frame, if needed.
                    switch -- $place_options {
                        ""      {}
                        default { _place configure $w.border.viewport.content {*}$place_options }
                    }

                    break
                }

                # Continue the recursive loop, if needed.
                set parent_addr [_winfo parent $parent_addr]
                switch -- $parent_addr {
                    ""  { break }
                }
            }

            return ""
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

                    # Check if the widget is scrollable or not.
                    switch -- $::ms::current($w,scrollable) {
                        false { return [interp invokehidden {} $w state] }
                        true  { return [$w.border.viewport.content state] }
                    }
                }
                1   {
                    # Synopsis:
                    #
                    # *window* **state** *statespec*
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

                    #######################################
                    ##                                   ##
                    ##     UPDATE THE WIDGET'S STATE     ##
                    ##                                   ##
                    #######################################

                    # Check if the widget is scrollable or not.
                    switch -- $::ms::current($w,scrollable) {
                        false {
                            ##########################
                            ##                      ##
                            ##     SIMPLE FRAME     ##
                            ##                      ##
                            ##########################

                            # Note: 'backgroundimage', 'borderwidth', 'cursor', 'padding', 'relief' and 'tile' are not allowed to change
                            #       if the statespec changes.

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

                            # background
                            switch -- $::ms::managed_by($w,background) {
                                developer { set background $::ms::current($w,background) }
                                Tk        { set background [_ttk_style lookup $::ms::current($w,style) -background $::ms::data($w,statespec) $::ms::default($w,background)] }
                            }

                            # bordercolor
                            switch -- $::ms::managed_by($w,bordercolor) {
                                developer { set bordercolor $::ms::current($w,bordercolor) }
                                Tk        { set bordercolor [_ttk_style lookup $::ms::current($w,style) -bordercolor $::ms::data($w,statespec) $::ms::default($w,bordercolor)] }
                            }


                            # Set the frame options.
                            set frame_options [list -background $background];

                            # Note: The '-bordercolor' option is not understanded by Tk canvases, but is made available trough
                            #       a carefull use of the '-borderwidth', '-highlightbackground', '-highlightcolor',
                            #       '-highlightthickness' and '-relief' options in a way that make the bordercolor option behave
                            #       like it behaves in other widgets that understands the bordercolor.

                            # Check the 'relief' type.
                            switch -- $::ms::current($w,relief) {
                                flat  -
                                solid {
                                    lappend frame_options -highlightbackground $bordercolor \
                                                               -highlightcolor $bordercolor;
                                }
                                default {
                                    lappend frame_options -highlightbackground $background \
                                                               -highlightcolor $background;
                                }
                            }

                            # Apply the changes.
                            interp invokehidden {} $w configure {*}$frame_options

                            return $states_that_have_changed
                        }
                        true {
                            ##############################
                            ##                          ##
                            ##     SCROLLABLE FRAME     ##
                            ##                          ##
                            ##############################

                            # Propagate the new statespec to the hull, border and content objects of
                            # the scrollable frame.
                            interp invokehidden {} $w state $statespec
                            $w.border state $statespec
                            $w.fake_x state $statespec
                            $w.fake_y state $statespec

                            return [$w.border.viewport.content state $statespec]
                        }
                    }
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
            # *window* **xview** **moveto** *fraction*
            # *window* **xview** **scroll** *number* *what*

            # Check if the widget has an active horizontal scrollbar.
            switch -- $::ms::data($w,scrollx) {
                on  {
                    switch -- [llength $args] {
                        0   {
                            # Synopsis:
                            #
                            # *window* **xview**

                            # Execute the command.
                            return [list $::ms::data($w,xview1) $::ms::data($w,xview2)]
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

                            # For performance reasons, we avoid the computation for the following cases:
                            if { $::ms::data($w,xview1) == $fraction } {
                                return ""
                            } elseif { ($::ms::data($w,xview2) == 1.0) && ($::ms::data($w,xview1) <= $fraction) } {
                                return ""
                            }

                            # Position the thumb with it's center placed at fraction.
                            set half_xview_diff       [expr { $::ms::data($w,xview_diff)/2.0 }]
                            set ::ms::data($w,xview1) [expr { $fraction-$half_xview_diff }]
                            set ::ms::data($w,xview2) [expr { $fraction+$half_xview_diff }]

                            if { $::ms::data($w,xview1) < 0 } {
                                # Override the previous coordinates.
                                # Position the thumb on the left side of the scrollbar.
                                set ::ms::data($w,xview1) 0
                                set ::ms::data($w,xview2) $::ms::data($w,xview_diff)
                            } elseif { $::ms::data($w,xview2) > 1.0 } {
                                # Override the previous coordinates.
                                # Position the thumb on the right side of the scrollbar.
                                set ::ms::data($w,xview1) [expr { 1.0-$::ms::data($w,xview_diff) }]
                                set ::ms::data($w,xview2) 1.0
                            }

                            # Compute the new horizontal coordinate of the content object.
                            set x [expr { round(floor(-$::ms::data($w,xview1)*$::ms::data($w,reqwidth))) }]

                            # Horizontal scroll stopper.
                            set x_limit [expr { round(floor(($::ms::data($w,reqwidth)-($::ms::data($w,reqwidth)*$::ms::data($w,xview_diff)))*-1.0)) }]
                            if { $x < $x_limit } {
                                set x $x_limit
                            }

                            # Move the content object horizontally.
                            _place configure $w.border.viewport.content -x $x

                            # Update the horizontal scrollbar thumb position.
                            $w.x set $::ms::data($w,xview1) $::ms::data($w,xview2)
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
                            switch -- [string is double -strict $number] {
                                0   { ::ms::Error "Invalid value, '$number'." $caller_info }
                            }

                            # Check the 'what' provided.
                            switch -- $what {
                                pages {
                                    # Note: A 'page' is 9/10 of the viewport width.
                                    set page   [expr { $::ms::data($w,width)*0.9 }]
                                    set amount [expr { $number*$page }]
                                }
                                units {
                                    if { $::ms::current($w,xscrollincrement) > 0 } {
                                        # Note: A 'unit' is '::ms::current($w,xscrollincrement)'.
                                        set unit   $::ms::current($w,xscrollincrement)
                                        set amount [expr { $number*$unit }]
                                    } else {
                                        # Note: A 'unit' is 1/10 of the viewport width.
                                        set unit   [expr { $::ms::data($w,width)*0.1 }]
                                        set amount [expr { $number*$unit }]
                                    }
                                }
                                default { return "" }
                            }

                            # Compute the fraction [0,1.0].
                            set fraction [expr { $::ms::data($w,xview1)+($amount/($::ms::data($w,reqwidth)*1.0)) }]
                            if { $fraction < 0 } {
                                set fraction 0
                            } elseif { $fraction > 1.0 } {
                                set fraction 1.0
                            }

                            # For performance reasons, we avoid the computation for the following cases:
                            if { $::ms::data($w,xview1) == $fraction } {
                                return ""
                            } elseif { ($::ms::data($w,xview2) == 1.0) && ($::ms::data($w,xview1) <= $fraction) } {
                                return ""
                            }

                            # Update the content area along the horizontal axis.
                            set ::ms::data($w,xview1) $fraction
                            set ::ms::data($w,xview2) [expr { $::ms::data($w,xview1)+$::ms::data($w,xview_diff) }]
                            if {$::ms::data($w,xview2) > 1.0} {
                                # Override the previous coordinates.
                                # Position the thumb on the right side of the scrollbar.
                                set ::ms::data($w,xview1) [expr { 1.0-$::ms::data($w,xview_diff) }]
                                set ::ms::data($w,xview2) 1.0
                            }

                            # Compute the new horizontal coordinate of the content object.
                            set x [expr { round(floor(-$::ms::data($w,xview1)*$::ms::data($w,reqwidth))) }]

                            # Horizontal scroll stopper.
                            set x_limit [expr { round(floor(($::ms::data($w,reqwidth)-($::ms::data($w,reqwidth)*$::ms::data($w,xview_diff)))*-1.0)) }]
                            if { $x < $x_limit } {
                                set x $x_limit
                            }

                            # Move the content object horizontally.
                            _place configure $w.border.viewport.content -x $x

                            # Update the horizontal scrollbar thumb position.
                            $w.x set $::ms::data($w,xview1) $::ms::data($w,xview2)
                        }
                        default { ::ms::Error "Invalid number of arguments." $caller_info }
                    }
                }
            }

            return ""
        }
        yview {
            # Synopsis:
            #
            # *window* **yview**
            # *window* **yview** **moveto** *fraction*
            # *window* **yview** **scroll** *number* *what*

            # Check if the widget has an active vertical scrollbar.
            switch -- $::ms::data($w,scrolly) {
                on  {
                    switch -- [llength $args] {
                        0   {
                            # Synopsis:
                            #
                            # *window* **yview**

                            # Execute the command.
                            return [list $::ms::data($w,yview1) $::ms::data($w,yview2)]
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

                            # For performance reasons, we avoid the computation for the following cases:
                            if { $::ms::data($w,yview1) == $fraction } {
                                return ""
                            } elseif { ($::ms::data($w,yview2) == 1.0) && ($::ms::data($w,yview1) <= $fraction) } {
                                return ""
                            }

                            # Position the thumb with it's center placed at fraction.
                            set half_yview_diff       [expr { $::ms::data($w,yview_diff)/2.0 }]
                            set ::ms::data($w,yview1) [expr { $fraction-$half_yview_diff }]
                            set ::ms::data($w,yview2) [expr { $fraction+$half_yview_diff }]

                            if { $::ms::data($w,yview1) < 0 } {
                                # Override the previous coordinates.
                                # Position the thumb on the top side of the scrollbar.
                                set ::ms::data($w,yview1) 0
                                set ::ms::data($w,yview2) $::ms::data($w,yview_diff)
                            } elseif { $::ms::data($w,yview2) > 1.0 } {
                                # Override the previous coordinates.
                                # Position the thumb on the bottom side of the scrollbar.
                                set ::ms::data($w,yview1) [expr { 1.0-$::ms::data($w,yview_diff) }]
                                set ::ms::data($w,yview2) 1.0
                            }

                            # Compute the new vertical coordinate of the content object.
                            set y [expr { round(floor(-$::ms::data($w,yview1)*$::ms::data($w,reqheight))) }]

                            # Vertical scroll stopper.
                            set y_limit [expr { round(floor(($::ms::data($w,reqheight)-($::ms::data($w,reqheight)*$::ms::data($w,yview_diff)))*-1.0)) }]
                            if { $y < $y_limit } {
                                set y $y_limit
                            }

                            # Move the content object vertically.
                            _place configure $w.border.viewport.content -y $y

                            # Update the vertical scrollbar thumb position.
                            $w.y set $::ms::data($w,yview1) $::ms::data($w,yview2)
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
                            switch -- [string is double -strict $number] {
                                0   { ::ms::Error "Invalid value, '$number'." $caller_info }
                            }

                            # Check the 'what' provided.
                            switch -- $what {
                                pages {
                                    # Note: A 'page' is 9/10 of the viewport width.
                                    set page   [expr { $::ms::data($w,width)*0.9 }]
                                    set amount [expr { $number*$page }]
                                }
                                units {
                                    if { $::ms::current($w,xscrollincrement) > 0 } {
                                        # Note: A 'unit' is '::ms::current($w,xscrollincrement)'.
                                        set unit   $::ms::current($w,xscrollincrement)
                                        set amount [expr { $number*$unit }]
                                    } else {
                                        # Note: A 'unit' is 1/10 of the viewport width.
                                        set unit   [expr { $::ms::data($w,width)*0.1 }]
                                        set amount [expr { $number*$unit }]
                                    }
                                }
                                default { return "" }
                            }

                            # Compute the fraction [0,1.0].
                            set fraction [expr { $::ms::data($w,yview1)+($amount/($::ms::data($w,reqheight)*1.0)) }]
                            if {$fraction < 0} {
                                set fraction 0
                            } elseif {$fraction > 1.0} {
                                set fraction 1.0
                            }

                            # For performance reasons, we avoid the computation for the following cases:
                            if { $::ms::data($w,yview1) == $fraction } {
                                return ""
                            } elseif { ($::ms::data($w,yview2) == 1.0) && ($::ms::data($w,yview1) <= $fraction) } {
                                return ""
                            }

                            # Update the content area along the vertical axis.
                            set ::ms::data($w,yview1) $fraction
                            set ::ms::data($w,yview2) [expr { $::ms::data($w,yview1)+$::ms::data($w,yview_diff) }]
                            if { $::ms::data($w,yview2) > 1.0 } {
                                # Override the previous coordinates.
                                # Position the thumb on the bottom side of the scrollbar.
                                set ::ms::data($w,yview1) [expr { 1.0-$::ms::data($w,yview_diff) }]
                                set ::ms::data($w,yview2) 1.0
                            }

                            # Compute the new vertical coordinate of the content object.
                            set y [expr { round(floor(-$::ms::data($w,yview1)*$::ms::data($w,reqheight))) }]

                            # Vertical scroll stopper.
                            set y_limit [expr { round(floor(($::ms::data($w,reqheight)-($::ms::data($w,reqheight)*$::ms::data($w,yview_diff)))*-1.0)) }]
                            if { $y < $y_limit } {
                                set y $y_limit
                            }

                            # Move the content object vertically.
                            _place configure $w.border.viewport.content -y $y

                            # Update the vertical scrollbar thumb position.
                            $w.y set $::ms::data($w,yview1) $::ms::data($w,yview2)
                        }
                    }
                }
            }

            return ""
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
# Update any frame widget that have stylename as its style.
#
# Where:
#
# stylename     Should be a string that specifies the stylename that was updated.
#
# caller_info   Should be the information on the developer command that generated the call to this procedure.
#
# It doesn't return anything.
proc ::ms::frame::Style_Update { stylename caller_info } {
    # Update all the frame widgets that have stylename as a style.
    foreach w $::ms::style($stylename,frame,addrs) {
        # Set the default value for each styleable option and if the option is managed by Tk, set also its current value.
        foreach option $::ms::frame(styleable,options) {
            set ::ms::default($w,$option) $::ms::styleopt($::ms::theme,TFrame,$option)

            switch -- $::ms::managed_by($w,$option) {
                Tk  {
                    switch -- [info exists ::ms::styleopt($::ms::theme,$stylename,$option)] {
                        0   { set ::ms::current($w,$option) $::ms::default($w,$option) }
                        1   { set ::ms::current($w,$option) $::ms::styleopt($::ms::theme,$stylename,$option) }
                    }
                }
            }
        }

        # Set the internal '-padding' option to always show the horizontal and vertical padding.
        switch -- [llength $::ms::current($w,padding)] {
            1       { set ::ms::data($w,padding) [list $::ms::current($w,padding) $::ms::current($w,padding)] }
            default { set ::ms::data($w,padding) $::ms::current($w,padding) }
        }

        #######################################
        ##                                   ##
        ##     UPDATE THE WIDGET'S STYLE     ##
        ##                                   ##
        #######################################

        # Note: 'backgroundimage', 'borderwidth', 'cursor', 'padding', 'relief' and 'tile' are not allowed to change
        #       if the statespec changes.

        # Check if the widget is scrollable or not.
        switch -- $::ms::current($w,scrollable) {
            false {
                ##########################
                ##                      ##
                ##     SIMPLE FRAME     ##
                ##                      ##
                ##########################

                ###################
                ##               ##
                ##     FRAME     ##
                ##               ##
                ###################

                # background
                switch -- $::ms::managed_by($w,background) {
                    developer { set background $::ms::current($w,background) }
                    Tk        { set background [_ttk_style lookup $::ms::current($w,style) -background $::ms::data($w,statespec) $::ms::default($w,background)] }
                }

                # bordercolor
                switch -- $::ms::managed_by($w,bordercolor) {
                    developer { set bordercolor $::ms::current($w,bordercolor) }
                    Tk        { set bordercolor [_ttk_style lookup $::ms::current($w,style) -bordercolor $::ms::data($w,statespec) $::ms::default($w,bordercolor)] }
                }


                # Set the frame options.
                set frame_options [list      -background $background \
                                        -backgroundimage $::ms::current($w,backgroundimage) \
                                            -borderwidth $::ms::current($w,borderwidth) \
                                                 -cursor $::ms::current($w,cursor) \
                                                   -padx [lindex $::ms::data($w,padding) 0] \
                                                   -pady [lindex $::ms::data($w,padding) 1] \
                                                 -relief $::ms::current($w,relief) \
                                                   -tile $::ms::current($w,tile)];

                # Note: The '-bordercolor' option is not understanded by Tk canvases, but is made available trough
                #       a carefull use of the '-borderwidth', '-highlightbackground', '-highlightcolor',
                #       '-highlightthickness' and '-relief' options in a way that make the bordercolor option behave
                #       like it behaves in other widgets that understands the bordercolor.

                # Check the 'relief' type.
                switch -- $::ms::current($w,relief) {
                    flat  -
                    solid {
                        lappend frame_options         -borderwidth 0 \
                                              -highlightbackground $bordercolor \
                                                   -highlightcolor $bordercolor \
                                               -highlightthickness $::ms::current($w,borderwidth) \
                                                           -relief flat;
                    }
                    default {
                        lappend frame_options         -borderwidth $::ms::current($w,borderwidth) \
                                              -highlightbackground $background \
                                                   -highlightcolor $background \
                                               -highlightthickness 0 \
                                                           -relief $::ms::current($w,relief);
                    }
                }

                # Apply the changes.
                interp invokehidden {} $w configure {*}$frame_options
            }
            true {
                ##############################
                ##                          ##
                ##     SCROLLABLE FRAME     ##
                ##                          ##
                ##############################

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

                ####################
                ##                ##
                ##     BORDER     ##
                ##                ##
                ####################

                # Set the border object style name.
                set ::ms::style($w,border) [string cat "_bg=" $::ms::current($w,background) \
                                                       "_bc=" $::ms::current($w,bordercolor) \
                                                       "_dc=" $::ms::current($w,darkcolor) \
                                                       "_lc=" $::ms::current($w,lightcolor) \
                                                       ".TFrame"];

                # If needed, create the border object style name.
                if { $::ms::style($w,border) ni $::ms::style($::ms::theme,created_by_mustang) } {
                    _ttk_style configure $::ms::style($w,border)  -background $::ms::current($w,background) \
                                                                 -bordercolor $::ms::current($w,bordercolor) \
                                                                   -darkcolor $::ms::current($w,darkcolor) \
                                                                  -lightcolor $::ms::current($w,lightcolor);

                    # Add the border object style name to the theme styles list created by mustang.
                    lappend ::ms::style($::ms::theme,created_by_mustang) $::ms::style($w,border)
                }

                # Initialize the border object mapping.
                set mapping [list ]

                # background
                switch -- $::ms::managed_by($w,background) {
                    developer { lappend mapping -background [list pressed $::ms::current($w,background)] }
                    Tk  {
                        # Check if a 'background' mapping exists for '::ms::current($w,style)'.
                        switch -- [info exists ::ms::stylemap($::ms::theme,$::ms::current($w,style),background)] {
                            1   { lappend mapping -background $::ms::stylemap($::ms::theme,$::ms::current($w,style),background) }
                        }
                    }
                }

                # bordercolor
                switch -- $::ms::managed_by($w,bordercolor) {
                    developer { lappend mapping -bordercolor [list pressed $::ms::current($w,bordercolor)] }
                    Tk  {
                        # Check if a 'bordercolor' mapping exists for 'stylename'.
                        switch -- [info exists ::ms::stylemap($::ms::theme,$stylename,bordercolor)] {
                            1   { lappend mapping -bordercolor $::ms::stylemap($::ms::theme,$stylename,bordercolor) }
                        }
                    }
                }

                # darkcolor
                switch -- $::ms::managed_by($w,darkcolor) {
                    developer { lappend mapping -darkcolor [list pressed $::ms::current($w,darkcolor)] }
                    Tk  {
                        # Check if a 'darkcolor' mapping exists for 'stylename'.
                        switch -- [info exists ::ms::stylemap($::ms::theme,$stylename,darkcolor)] {
                            1   { lappend mapping -darkcolor $::ms::stylemap($::ms::theme,$stylename,darkcolor) }
                        }
                    }
                }

                # lightcolor
                switch -- $::ms::managed_by($w,lightcolor) {
                    developer { lappend mapping -lightcolor [list pressed $::ms::current($w,lightcolor)] }
                    Tk  {
                        # Check if a 'lightcolor' mapping exists for 'stylename'.
                        switch -- [info exists ::ms::stylemap($::ms::theme,$stylename,lightcolor)] {
                            1   { lappend mapping -lightcolor $::ms::stylemap($::ms::theme,$stylename,lightcolor) }
                        }
                    }
                }

                # If needed, create the border object mapping.
                if { $mapping ni $::ms::stylemap($::ms::theme,created_by_mustang) } {
                    _ttk_style map $::ms::style($w,border) {*}$mapping

                    # Add the border object mapping to the stylemap list containing all the mappings
                    # created by mustang for the current theme.
                    lappend ::ms::stylemap($::ms::theme,created_by_mustang) $mapping
                }

                # Apply the changes.
                $w.border configure -borderwidth $::ms::current($w,borderwidth) \
                                         -relief $::ms::current($w,relief) \
                                          -style $::ms::style($w,border);

                ##################################
                ##                              ##
                ##     VIEWPORT AND CONTENT     ##
                ##                              ##
                ##################################

                # Note: The viewport and the content objects will have the same style, '::ms::style($w,content)'.

                # Set the content and viewport objects style name.
                set ::ms::style($w,content) [string cat "_bg=" $::ms::current($w,background) \
                                                        "." $stylename];

                # If needed, create the content and viewport objects style name.
                if { $::ms::style($w,content) ni $::ms::style($::ms::theme,created_by_mustang) } {
                    _ttk_style configure $::ms::style($w,content) -background $::ms::current($w,background)

                    # Add the content and viewport objects style name to the theme styles list created by mustang.
                    lappend ::ms::style($::ms::theme,created_by_mustang) $::ms::style($w,content)
                }

                # Initialize the content and viewport objects mapping.
                set mapping [list ]

                # background
                switch -- $::ms::managed_by($w,background) {
                    developer { lappend mapping -background [list pressed $::ms::current($w,background)] }
                    Tk  {
                        # Check if a 'background' mapping exists for 'stylename'.
                        switch -- [info exists ::ms::stylemap($::ms::theme,$stylename,background)] {
                            1   { lappend mapping -background $::ms::stylemap($::ms::theme,$stylename,background) }
                        }
                    }
                }

                # If needed, create the content and viewport objects mapping.
                if { $mapping ni $::ms::stylemap($::ms::theme,created_by_mustang) } {
                    _ttk_style map $::ms::style($w,content) {*}$mapping

                    # Add the content and viewport objects mapping to the stylemap list containing all the mappings
                    # created by mustang for the current theme.
                    lappend ::ms::stylemap($::ms::theme,created_by_mustang) $mapping
                }

                # Apply the changes.
                $w.border.viewport configure  -cursor $::ms::current($w,cursor) \
                                               -style $::ms::style($w,content);

                $w.border.viewport.content configure  -cursor $::ms::current($w,cursor) \
                                                     -padding $::ms::current($w,padding) \
                                                       -style $::ms::style($w,content);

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
                ::ms::frame::Scrollbar_Update $w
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

## Configure
#
# Manage the **Configure** event on a widget.
#
# Where:
#
# w               Should be the widget's real address involved.
#
# width, height   Should be the new width and height of the widget.
#                 These values should be provided by the <Configure> event.
#
# It doesn't return anything.
proc ::ms::frame::Configure { w width height } {
    # Check if we are here due to a widget's configure command or not.
    switch -- [info exists ::ms::temp($w,height)] {
        1   {
            set ::ms::current($w,height) $::ms::temp($w,height)
            set ::ms::current($w,width)  $::ms::temp($w,width)
        }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        true {
            # Note: The configure event have already happened.
            #       We just need to propagate the event inside the content
            #       and check if the scrollbar/s are updated/needed.

            set ::ms::data($w,height) $height
            set ::ms::data($w,width)  $width

            ::ms::frame::Scrollbar_Update $w
        }
    }

    return ""
}

## Destroy
#
# Manage the **Destroy** event on the widget.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::frame::Destroy { w } {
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

    # Remove the widget's real address from the frame classtype real address list.
    set index [lsearch -exact $::ms::addr(frame,classtype) $w]
    switch -- $index {
        -1      {}
        default { set ::ms::addr(frame,classtype) [lremove $::ms::addr(frame,classtype) $index] }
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

    # Remove the widget's real address from the style list that contains all the frame classtype real addresses
    # with style '::ms::current($w,style)'.
    set index [lsearch -exact $::ms::style($::ms::current($w,style),frame,addrs) $w]
    switch -- $index {
        -1      {}
        default { set ::ms::style($::ms::current($w,style),frame,addrs) [lremove $::ms::style($::ms::current($w,style),frame,addrs) $index] }
    }

    # If needed, remove the '::ms::current($w,style)' from the style list that contains all the available styles
    # for the frame classtype.
    switch -- [llength $::ms::style($::ms::current($w,style),frame,addrs)] {
        0   {
            set index [lsearch -exact $::ms::style(frame,classtype) $::ms::current($w,style)]
            switch -- $index {
                -1      {}
                default { set ::ms::style(frame,classtype) [lremove $::ms::style(frame,classtype) $index] }
            }
        }
    }

    # Check if the widget is scrollable or not.
    switch -- $::ms::current($w,scrollable) {
        true {
            # Remove the widget's real address from the megawidget real address list.
            set index [lsearch -exact $::ms::addr(megawidgets) $w]
            switch -- $index {
                -1      {}
                default { set ::ms::addr(megawidgets) [lremove $::ms::addr(megawidgets) $index] }
            }

            # Remove the widget's real address from the megawidget container real address list.
            set index [lsearch -exact $::ms::addr(megawidgets,containers) $w]
            switch -- $index {
                -1      {}
                default { set ::ms::addr(megawidgets,containers) [lremove $::ms::addr(megawidgets,containers) $index] }
            }

            # Remove the widget's real address from the megawidget scrollable real address list.
            set index [lsearch -exact $::ms::addr(megawidgets,scrollable) $w]
            switch -- $index {
                -1      {}
                default { set ::ms::addr(megawidgets,scrollable) [lremove $::ms::addr(megawidgets,scrollable) $index] }
            }

            # Destroy the bindings for the widget's real address in its related toplevel.
            ::ms::Traverse_CleanUp $w
        }
    }

    # Destroy every widget's variables previously created.
    unset -nocomplain -- ::ms::addr($short_addr,real) \
                         ::ms::addr($w,short) \
                         ::ms::addr($w.border,short) \
                         ::ms::addr($w.border.viewport,short) \
                         ::ms::addr($w.border.viewport.content,short) \
                         ::ms::addr($w.fake_x,short) \
                         ::ms::addr($w.fake_y,short) \
                         ::ms::addr($w.x,short) \
                         ::ms::addr($w.y,short);

    unset -nocomplain -- ::ms::addr($w,border) \
                         ::ms::addr($w,toplevel) \
                         ::ms::addr($w,widget);

    unset -nocomplain -- ::ms::current($w,background) \
                         ::ms::current($w,backgroundimage) \
                         ::ms::current($w,bordercolor) \
                         ::ms::current($w,borderwidth) \
                         ::ms::current($w,class) \
                         ::ms::current($w,cmenu) \
                         ::ms::current($w,cursor) \
                         ::ms::current($w,darkcolor) \
                         ::ms::current($w,height) \
                         ::ms::current($w,lightcolor) \
                         ::ms::current($w,padding) \
                         ::ms::current($w,relief) \
                         ::ms::current($w,scrollable) \
                         ::ms::current($w,shellbackground) \
                         ::ms::current($w,state) \
                         ::ms::current($w,style) \
                         ::ms::current($w,takefocus) \
                         ::ms::current($w,tile) \
                         ::ms::current($w,width) \
                         ::ms::current($w,xscrollincrement) \
                         ::ms::current($w,yscrollincrement);

    unset -nocomplain -- ::ms::data($w,classtype) \
                         ::ms::data($w,height) \
                         ::ms::data($w,reqheight) \
                         ::ms::data($w,reqwidth) \
                         ::ms::data($w,scrollx) \
                         ::ms::data($w,scrolly) \
                         ::ms::data($w,statespec) \
                         ::ms::data($w,token) \
                         ::ms::data($w,width) \
                         ::ms::data($w,xview1) \
                         ::ms::data($w,xview2) \
                         ::ms::data($w,xview_diff) \
                         ::ms::data($w,yview1) \
                         ::ms::data($w,yview2) \
                         ::ms::data($w,yview_diff);

    unset -nocomplain -- ::ms::default($w,background) \
                         ::ms::default($w,backgroundimage) \
                         ::ms::default($w,bordercolor) \
                         ::ms::default($w,borderwidth) \
                         ::ms::default($w,class) \
                         ::ms::default($w,cmenu) \
                         ::ms::default($w,cursor) \
                         ::ms::default($w,darkcolor) \
                         ::ms::default($w,height) \
                         ::ms::default($w,lightcolor) \
                         ::ms::default($w,padding) \
                         ::ms::default($w,relief) \
                         ::ms::default($w,scrollable) \
                         ::ms::default($w,shellbackground) \
                         ::ms::default($w,state) \
                         ::ms::default($w,style) \
                         ::ms::default($w,takefocus) \
                         ::ms::default($w,tile) \
                         ::ms::default($w,width) \
                         ::ms::default($w,xscrollincrement) \
                         ::ms::default($w,yscrollincrement);

    unset -nocomplain -- ::ms::managed_by($w,background) \
                         ::ms::managed_by($w,backgroundimage) \
                         ::ms::managed_by($w,bordercolor) \
                         ::ms::managed_by($w,borderwidth) \
                         ::ms::managed_by($w,cursor) \
                         ::ms::managed_by($w,darkcolor) \
                         ::ms::managed_by($w,lightcolor) \
                         ::ms::managed_by($w,padding) \
                         ::ms::managed_by($w,relief) \
                         ::ms::managed_by($w,tile) \
                         ::ms::managed_by($w,shellbackground);

    unset -nocomplain -- ::ms::style($w,border) \
                         ::ms::style($w,hull) \
                         ::ms::style($w,content) \
                         ::ms::style($w,widget);

    return ""
}

## FocusOut
#
# Manage the **FocusOut** event.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::frame::FocusOut { w } {
    # Check if a contextual menu was assigned to the widget.
    # If not, use the contextual menu of the widget's toplevel.
    set cmenu $::ms::current($w,cmenu)
    switch -- $cmenu {
        ""  { set cmenu $::ms::current($::ms::addr($w,toplevel),cmenu) }
    }

    # If 'cmenu' exists (meaning it's open), do not loose the focus (graphically).
    switch -- [_winfo exists $cmenu] {
        0   { ::ms::frame::Pathname_Cmd $w state [list !focus] }
        1   { ::ms::frame::Pathname_Cmd $w state [list  focus] }
    }

    return ""
}

#######################
##                   ##
##     SCROLLBAR     ##
##                   ##
#######################

## Scrollbar_ButtonPress
#
# Manage the **ButtonPress** event on a scrollable frame internal scrollbar.
#
# Where:
#
# w        Should be the widget's real address involved.
#
# orient   Specifies a string (**horizontal** or **vertical**) indicating
#          the orientation of the scrollbar.
#
# x, y     Should be the (x,y) mouse pointer coordinates of the event.
#          These values should be provided by the **ButtonPress** event.
#
# It doesn't return anything.
proc ::ms::frame::Scrollbar_ButtonPress { w orient x y }  {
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
                                    ::ms::frame::Pathname_Cmd $w xview moveto $::ms::temp(fraction)
                                }
                                scroll {
                                    set xviews [$w.x get]
                                    set xview1 [lindex $xviews 0]
                                    set xview2 [lindex $xviews 1]

                                    if { $::ms::temp(fraction) < $xview1 } {
                                        # The User has click on the left trough.

                                        # Scroll the thumb by one page towards the left.
                                        ::ms::frame::Pathname_Cmd $w xview scroll -1 pages

                                        set ::ms::temp(drag_allowed) yes
                                    } elseif { $::ms::temp(fraction) > $xview2 } {
                                        # The User has click on the right trough.

                                        # Scroll the thumb by one page towards the right.
                                        ::ms::frame::Pathname_Cmd $w xview scroll 1 pages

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
                                    ::ms::frame::Pathname_Cmd $w yview moveto $::ms::temp(fraction)
                                }
                                scroll {
                                    set yviews [$w.y get]
                                    set yview1 [lindex $yviews 0]
                                    set yview2 [lindex $yviews 1]

                                    if { $::ms::temp(fraction) < $yview1 } {
                                        # The User has click on the top trough.

                                        # Scroll the thumb by one page towards the top.
                                        ::ms::frame::Pathname_Cmd $w yview scroll -1 pages

                                        set ::ms::temp(drag_allowed) yes
                                    } elseif { $::ms::temp(fraction) > $yview2 } {
                                        # The User has click on the bottom trough.

                                        # Scroll the thumb by one page towards the bottom.
                                        ::ms::frame::Pathname_Cmd $w yview scroll 1 pages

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
# Manage the **ButtonRelease** event on a scrollable frame internal scrollbar.
#
# It doesn't return anything.
proc ::ms::frame::Scrollbar_ButtonRelease {} {
    unset -nocomplain -- ::ms::temp(drag_allowed) \
                         ::ms::temp(fraction) \
                         ::ms::temp(xpress) \
                         ::ms::temp(ypress);

    return ""
}

## Scrollbar_Drag
#
# Manage the **B1-Motion** event on a scrollable frame internal scrollbar.
#
# Where:
#
# w        Should be the widget's real address involved.
#
# orient   Specifies a string (**horizontal** or **vertical**) indicating
#          the orientation of the scrollbar.
#
# x, y     Should be the (x,y) mouse pointer coordinates of the event.
#          These values should be provided by the **Motion** event.
#
# It doesn't return anything.
proc ::ms::frame::Scrollbar_Drag { w orient x y } {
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
            ::ms::frame::Pathname_Cmd $w xview moveto $fraction
        }
        vertical {
            # Compute the 'fraction' after the drag movement.
            set delta    [$w.y delta $delta_x $delta_y]
            set fraction [expr { $::ms::temp(fraction)+$delta }]

            # Move the vertical scrollbar to 'fraction'.
            ::ms::frame::Pathname_Cmd $w yview moveto $fraction
        }
    }

    return ""
}

## Scrollbar_Update
#
# Manage the scrollable frame scrollbars movements and displays.
#
# Where:
#
# w   Should be the widget's real address involved.
#
# It doesn't return anything.
proc ::ms::frame::Scrollbar_Update { w } {
    update

    set place_options [list ]

    ##################################
    ##                              ##
    ##     HORIZONTAL SCROLLBAR     ##
    ##                              ##
    ##################################

    # Get the content required width.
    set ::ms::data($w,reqwidth) [_winfo reqwidth  $w.border.viewport.content]

    if { $::ms::data($w,width) < $::ms::data($w,reqwidth) } {
        # Update the content area along the horizontal axis.
        set ::ms::data($w,xview_diff) [expr { ($::ms::data($w,width)*1.0)/$::ms::data($w,reqwidth) }]
        set ::ms::data($w,xview2)     [expr { $::ms::data($w,xview1)+$::ms::data($w,xview_diff) }]
        if { $::ms::data($w,xview2) > 1.0 } {
            set ::ms::data($w,xview1) [expr { 1.0-$::ms::data($w,xview_diff) }]
            set ::ms::data($w,xview2) 1.0
        }

        # Compute the new horizontal coordinate of the content object.
        set x [expr { -$::ms::data($w,xview1)*$::ms::data($w,reqwidth) }]

        # Horizontal scroll stopper.
        set x_limit [expr { round(floor(($::ms::data($w,reqwidth)-($::ms::data($w,reqwidth)*$::ms::data($w,xview_diff)))*-1.0)) }]
        if { $x < $x_limit } {
            set x $x_limit
        }

        # Register the 'content' object place 'x' coordinate to enforce.
        lappend place_options -x $x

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
    } else {
        # Update the content area along the horizontal axis.
        set ::ms::data($w,xview1)     0
        set ::ms::data($w,xview2)     1.0
        set ::ms::data($w,xview_diff) 1.0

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

                # Register the 'content' object place 'x' coordinate to enforce.
                lappend place_options -x 0
            }
        }
    }

    ################################
    ##                            ##
    ##     VERTICAL SCROLLBAR     ##
    ##                            ##
    ################################

    # Get the content required height.
    set ::ms::data($w,reqheight) [_winfo reqheight $w.border.viewport.content]

    if { $::ms::data($w,height) < $::ms::data($w,reqheight) } {
        # Update the content area along the vertical axis.
        set ::ms::data($w,yview_diff) [expr { ($::ms::data($w,height)*1.0)/$::ms::data($w,reqheight) }]
        set ::ms::data($w,yview2)     [expr { $::ms::data($w,yview1)+$::ms::data($w,yview_diff) }]
        if { $::ms::data($w,yview2) > 1.0 } {
            set ::ms::data($w,yview1) [expr { 1.0-$::ms::data($w,yview_diff) }]
            set ::ms::data($w,yview2) 1.0
        }

        # Compute the new vertical coordinate of the content object.
        set y [expr { -$::ms::data($w,yview1)*$::ms::data($w,reqheight) }]

        # Vertical scroll stopper.
        set y_limit [expr { round(floor(($::ms::data($w,reqheight)-($::ms::data($w,reqheight)*$::ms::data($w,yview_diff)))*-1.0)) }]
        if { $y < $y_limit } {
            set y $y_limit
        }

        # Register the 'content' object place 'y' coordinate to enforce.
        lappend place_options -y $y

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
    } else {
        # Update the content area along the vertical axis.
        set ::ms::data($w,yview1)     0
        set ::ms::data($w,yview2)     1.0
        set ::ms::data($w,yview_diff) 1.0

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

                # Register the 'content' object place 'y' coordinate to enforce.
                lappend place_options -y 0
            }
        }
    }

    # Update the horizontal and vertical scrollbars thumbs positions.
    $w.x set $::ms::data($w,xview1) $::ms::data($w,xview2)
    $w.y set $::ms::data($w,yview1) $::ms::data($w,yview2)

    # Move the content, if needed.
    switch -- $place_options {
        ""      {}
        default { _place configure $w.border.viewport.content {*}$place_options }
    }

    update idletasks

    return ""
}

#*EOF*