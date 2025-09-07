import scene.Credits;
import haxe.Log;
import hxd.Res;
import scene.Splash;
import hxd.App;
import hxd.res.DefaultFont;
import h2d.Bitmap;
import h2d.Text;
import h2d.Tile;

class Main extends hxd.App {
	var bmp:Bitmap;

	override function init() {
		Res.initLocal();
		s2d = new Credits(() -> {});

		// allocate a Texture with red color and creates a 100x100 Tile from it
		// var tile = Tile.fromColor(0xFF0000, 100, 100);
	}

	// on each frame
	override function update(dt:Float) {
		// increment the display bitmap rotation by 0.1 radians
		s2d.y += 100 * dt;
	}

	static function main() {
		new Main();
	}
}
