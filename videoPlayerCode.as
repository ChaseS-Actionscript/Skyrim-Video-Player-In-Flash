/*_root.createEmptyMovieClip("image_mc", _root.getNextHighestDepth());
var mclListener:Object = new Object();
var image_mcl:MovieClipLoader = new MovieClipLoader();*/
function zfill(inputString:String, desiredLength:Number):String {
    var paddedString:String = inputString;
    while (paddedString.length < desiredLength) {
        paddedString = "0" + paddedString;
    }
    return paddedString;
}
this.createEmptyMovieClip("image_mc", this.getNextHighestDepth());
var mclListener:Object = new Object();
mclListener.onLoadInit = function(target_mc:MovieClip) {
    target_mc.clear();
	target_mc._x = Stage.width/2-target_mc._width/2;
    target_mc._y = Stage.height/2-target_mc._height/2;
    var w:Number = target_mc._width;
    var h:Number = target_mc._height;
    target_mc.lineStyle(4, 0x000000);
    target_mc.moveTo(0, 0);
    target_mc.lineTo(w, 0);
    target_mc.lineTo(w, h);
    target_mc.lineTo(0, h);
    target_mc.lineTo(0, 0);
    target_mc._rotation = 3;
};
mclListener.onLoadError = function(target_mc:MovieClip, errorCode:String, httpStatus:Number){
	trace(errorCode);
};
var iterator:Number = 1;
mclListener.onLoadComplete = function(target_mc:MovieClip, httpStatus:Number){
	if (iterator <= 4610){
	setInterval(function(){
	iterator++;
	image_mcl.loadClip("output_"+zfill(String(iterator), 4)+".png", image_mc);}, 1000);
	}
	trace("output_"+zfill(String(iterator), 4)+".png");
};
var image_mcl:MovieClipLoader = new MovieClipLoader();
image_mcl.addListener(mclListener);
/*for (i=1; i<=10; i++){
image_mcl.loadClip("output_"+zfill(String(i), 4)+".png", image_mc);
}*/
image_mcl.loadClip("output_" + zfill(String(iterator), 4) + ".png", image_mc);
function everyFrame(frame_mc:MovieClip):Number{
	return frame_mc._currentframe;
}

//image_mc.onEnterFrame = function():Void{

//image_mcl.loadClip("output_"+zfill(String(1), 4)+".png", image_mc);

//image_mcl.unloadClip(image_mc);

//};
//image_mc.onEnterFrame = function():Void{
//trace("output_"+zfill(String(iterator), 4)+".png");

//}
//image_mcl.loadClip("output_"+zfill(String(40), 4)+".png", image_mc);
stop();