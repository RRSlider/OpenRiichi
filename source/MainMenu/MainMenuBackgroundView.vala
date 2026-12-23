using Engine;

class MainMenuBackgroundView : View2D
{
    private TileMenuView tile_view;

    private TileTextureEnum texture_type;
    private Color tile_front_color;
    private Color tile_back_color;

    public MainMenuBackgroundView(TileTextureEnum texture_type, Color tile_front_color, Color tile_back_color)
    {
        tile_view = new TileMenuView();
        this.texture_type = texture_type;
        this.tile_front_color = tile_front_color;
        this.tile_back_color = tile_back_color;
    }

    public override void added()
    {
        add_child(new MainMenuBackgroundImageView());

        add_child(tile_view);
        tile_view.texture_type = texture_type;
        tile_view.front_color = tile_front_color;
        tile_view.back_color = tile_back_color;
        tile_view.outer_anchor = Vec2(0.29f, 0.5f);
        tile_view.position = Vec2(0, 125);
    }

    public void set_home(bool active) { tile_view.visible = active; }

    public override void resized()
    {
        tile_view.size = Size2(680, 435);
    }
}

class MainMenuBackgroundImageView : View2D
{
    public override void added()
    {
        var felt = new ImageControl("field_high");
        add_child(felt);
        felt.resize_style = ResizeStyle.RELATIVE;
        var wash = new RectangleControl();
        add_child(wash);
        wash.resize_style = ResizeStyle.RELATIVE;
        wash.color = Color(0.004f, 0.052f, 0.044f, 0.91f);
        foreach (int sign in new int[]{-1, 1})
        {
            var line = new RectangleControl();
            add_child(line);
            line.outer_anchor = Vec2(0.5f, sign == 1 ? 1 : 0);
            line.position = Vec2(0, -18 * sign);
            line.resize_style = ResizeStyle.RELATIVE;
            line.relative_size = Size2(0.966f, 0.0015f);
            line.color = Color(0.81f, 0.67f, 0.43f, 0.65f);
        }
    }
}
