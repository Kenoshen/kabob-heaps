package scene;

import hxd.Window;
import haxe.Timer;
import h2d.Bitmap;
import hxd.Res;
import h2d.Scene;

/*
	README:

	This file should probably not be edited directly.  If you want to add splash images to the game, just add them
	in the res/splash/ directory.  The images get loaded in alphabetical order, so just add or remove the images
	and it will automatically be updated here.

 */
class Splash extends Scene {
	// 10% padding around images
	public static inline var padding = 0.1;
	// 1 second of delay between switching to different splashes
	public static inline var slideTimingMs = 3000;
	// location of the splash screen images
	public static inline var splashImageDir = "splash/";

	public function new(onDone:() -> Void) {
		super();
		var splashDirectory = Res.loader.dir(splashImageDir);
		var splashBitmaps = splashDirectory.map((res) -> {
			var t = res.toTile();
			var b = new Bitmap(t);
			if (t.width >= t.height) {
				b.setScale(width * (1.0 - padding) / t.width);
				b.setPosition(width * (0.5 * padding), height * 0.5 - t.height * 0.5 * b.scaleY);
			} else {
				b.setScale(height * (1.0 - padding) / t.height);
				b.setPosition(width * 0.5 - t.width * 0.5 * b.scaleX, height * (0.5 * padding));
			}
			return b;
		});

		var index = -1;
		var t = new Timer(slideTimingMs);
		var cur:Bitmap = null;
		var inputListener:hxd.Event->Void = null;
		var next = () -> {
			index++;
			if (index >= splashBitmaps.length) {
				onDone();
				t.stop();
				if (inputListener != null) {
					Window.getInstance().removeEventTarget(inputListener);
				}
				return;
			}
			if (cur != null) {
				removeChild(cur);
			}
			cur = splashBitmaps[index];
			addChild(cur);
		};
		t.run = next;
		next();
		inputListener = (et) -> {
			var goToNext = false;
			switch (et.kind) {
				case EKeyDown:
					goToNext = true;
				case EPush:
					goToNext = true;
				default:
					return;
			}
			if (goToNext) {
				// reset the timer
				t.stop();
				t = new Timer(slideTimingMs);
				t.run = next;
				next();
			}
		}
		Window.getInstance().addEventTarget(inputListener);
	}
}
