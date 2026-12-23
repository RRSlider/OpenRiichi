using Engine;
using Gee;
using GameServer;

class MainMenuView : MenuSubView
{
    public signal GameController menu_game_start(GameStartInfo info, ServerSettings settings, IGameConnection connection, int player_index);
    public signal void restart();

    private View2D identity;
    public signal void home_visible(bool active);

    private void title_line(string str, float px, float y, Color tint, string face)
    {
        var line = new LabelControl();
        identity.add_child(line);
        line.font_type = face;
        line.font_size = px;
        line.text = str;
        line.outer_anchor = Vec2(0.29f, 0.5f);
        line.position = Vec2(0, y);
        line.color = tint;
    }

    protected override void load()
    {
        identity = new View2D();
        add_child(identity);
        var gold = Color(0.88f, 0.73f, 0.49f, 1);
        title_line("OpenRiichi", 87, -53, Color(1, 0.955f, 0.84f, 1), "Noto Serif CJK JP Bold");
        title_line("リ ー チ   麻 雀", 29, -133, gold, "Noto Serif CJK JP Bold");
        foreach (int sign in new int[]{-1, 1})
        {
            var rule = new RectangleControl();
            identity.add_child(rule);
            rule.outer_anchor = Vec2(0.29f, 0.5f);
            rule.position = Vec2(172 * sign, -133);
            rule.size = Size2(98, 1);
            rule.color = gold;
        }
        main_buttons_control.outer_anchor = Vec2(0.72f, 0.5f);
        main_buttons_control.inner_anchor = Vec2(0.5f, 0.5f);
        main_buttons_control.position = Vec2(0, 0);
        main_buttons_control.padding = 14;
    }

    protected override void set_visibility(bool active)
    {
        on_home = active;
        identity.visible = active && size.width >= 1090;
        home_visible(active && size.width >= 1090);
    }

    protected override void resized()
    {
        if (identity == null) return;
        bool wide = size.width >= 1090;
        identity.visible = wide && on_home;
        main_buttons_control.outer_anchor = Vec2(wide ? 0.72f : 0.5f, 0.5f);
        home_visible(on_home && wide);
    }
    private bool on_home = true;

    private void singleplayer()
    {
        SingleplayerMenuView singleplayer_menu_view = new SingleplayerMenuView();
        singleplayer_menu_view.menu_game_start.connect(game_start);
        load_sub_view(singleplayer_menu_view);
    }

    public void open_local_table()
    {
        var table = new ServerMenuView.create_server(Environment.preferred_name(), false);
        table.start.connect((info, settings, connection, index) => { game_start(info, settings, connection, index); });
        load_sub_view(table);
    }

    private void multiplayer()
    {
        MultiplayerMenuView multiplayer_menu_view = new MultiplayerMenuView();
        multiplayer_menu_view.menu_game_start.connect(game_start);
        load_sub_view(multiplayer_menu_view);
    }

    private void options()
    {
        OptionsMenuView options_view = new OptionsMenuView();
        options_view.finish.connect(options_apply);
        load_sub_view(options_view);
    }

    private void about()
    {
        AboutMenuView about_view = new AboutMenuView();
        load_sub_view(about_view);
    }

    private void options_apply()
    {
        restart();
    }

    private GameController game_start(GameStartInfo info, ServerSettings settings, IGameConnection connection, int player_index)
    {
        return menu_game_start(info, settings, connection, player_index);
    }

    protected override ArrayList<MenuTextButton>? get_main_buttons()
    {
        ArrayList<MenuTextButton> buttons = new ArrayList<MenuTextButton>();

        MenuTextButton singleplayer_button = new MenuTextButton("MenuButtonBig", "Single player");
        singleplayer_button.clicked.connect(singleplayer);
        buttons.add(singleplayer_button);

        MenuTextButton multiplayer_button = new MenuTextButton("MenuButtonBig", "Multiplayer");
        multiplayer_button.clicked.connect(multiplayer);
        buttons.add(multiplayer_button);

        MenuTextButton options_button = new MenuTextButton("MenuButtonBig", "Settings");
        options_button.clicked.connect(options);
        buttons.add(options_button);

        MenuTextButton about_button = new MenuTextButton("MenuButtonBig", "About");
        about_button.clicked.connect(about);
        buttons.add(about_button);

        MenuTextButton exit_button = new MenuTextButton("MenuButtonBig", "Quit");
        exit_button.clicked.connect(do_finish);
        buttons.add(exit_button);

        return buttons;
    }
}

class MainMenuControlView : View2D
{
    private MainMenuBackgroundView background_view;
    private MainMenuView main_view;

    public signal GameController game_start(GameStartInfo info, ServerSettings settings, IGameConnection connection, int player_index);
    public signal void restart();
    public signal void quit();

    public MainMenuControlView()
    {
        Options options = new Options.from_disk();
        background_view = new MainMenuBackgroundView(options.tile_textures, options.tile_fore_color, options.tile_back_color);
    }

    private GameController menu_game_start(GameStartInfo info, ServerSettings settings, IGameConnection connection, int player_index)
    {
        return game_start(info, settings, connection, player_index);
    }

    private void do_restart()
    {
        restart();
    }

    private void do_quit()
    {
        quit();
    }

    protected override void resized()
    {
        main_view.size = Size2(size.width, size.height - 44);
    }

    protected override void added()
    {
        add_child(background_view);

        main_view = new MainMenuView();
        main_view.home_visible.connect(background_view.set_home);
        main_view.menu_game_start.connect(menu_game_start);
        main_view.restart.connect(do_restart);
        main_view.finish.connect(do_quit);
        add_child(main_view);
        main_view.resize_style = ResizeStyle.ABSOLUTE;
        main_view.inner_anchor = Vec2(0.5f, 0);
        main_view.outer_anchor = Vec2(0.5f, 0);
        if (open_table_on_start && Environment.preferred_name() != "")
        {
            open_table_on_start = false;
            main_view.open_local_table();
        }
    }
}
