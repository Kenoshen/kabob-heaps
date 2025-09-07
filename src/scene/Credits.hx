package scene;

import h2d.RenderContext;
import hxd.res.DefaultFont;
import h2d.Text;
import hxd.res.Resource;
import hxd.Window;
import haxe.Timer;
import h2d.Bitmap;
import hxd.Res;
import h2d.Scene;

/*
	README:

	This file should probably not be edited directly. There is a json file in the res/credits/ folder that you can
	add names to as well as images.  These all get loaded in and shown on the credits screen. 

 */
class Credits extends Scene {
	// 10% padding around credits
	public static inline var padding = 0.1;
	// x number of pixels per second
	public static inline var scrollSpeed = 100;
	// location of the credits directory
	public static inline var creditsDir = "credits/";
	// the name of the json metadata file that will build the credits screen
	public static inline var metadataFilename = "credits.json";
	// the sub folder name of the credits images directory
	public static inline var imagesDir = "images/";
	// the maximum pixel size of any credits image
	public static inline var maxImageSize = 200;

	public function new(onDone:() -> Void) {
		super();
		var metaJson:String = Res.loader.load(creditsDir + metadataFilename).toText();
		var meta:haxe.DynamicAccess<Dynamic> = haxe.Json.parse(metaJson);
		var credits:Array<Dynamic> = meta.get("credits");
		var defaultFont = DefaultFont.get().clone();
		var headerFont = defaultFont.clone();
		defaultFont.resizeTo(24);
		headerFont.resizeTo(48);
		var curOffset = 0.0;
		var center = width * 0.5;
		for (item in credits) {
			var t = new Text(defaultFont, this);
			if (item.type == "header") {
				t.font = headerFont;
				curOffset += 10;
			}
			t.textAlign = Center;
			t.text = item.value.join("\n");
			t.setPosition(center, curOffset);
			curOffset += t.textHeight;
		}

		var imageDir = Res.loader.dir(creditsDir + imagesDir);
		for (res in imageDir) {
			var t = res.toTile();
			var b = new Bitmap(t, this);
			if (t.width >= t.height) {
				b.setScale(maxImageSize / t.width);
			} else {
				b.setScale(maxImageSize / t.height);
			}
			b.setPosition(center - t.width * b.scaleX * 0.5, curOffset);
			curOffset += t.height * b.scaleY;
		}
	}
}
