package  {
	
	import flash.display.MovieClip;
	import flash.display.StageDisplayState;
	import flash.display.StageScaleMode;
	import flash.ui.Mouse;
	import flash.ui.Keyboard;
	import flash.events.KeyboardEvent;
	import flash.system.Capabilities;
	import flash.display.Loader;
	import flash.events.IOErrorEvent;
	import flash.events.Event;
	import flash.filesystem.File;
	import flash.filesystem.FileStream;
	import flash.filesystem.FileMode;
	import flash.net.URLRequest;
	import flash.media.Video;
	import flash.net.NetConnection;
	import flash.net.NetStream;
	import flash.events.NetStatusEvent;
	import flash.events.AsyncErrorEvent;
	import flash.desktop.NativeApplication;
	
	import com.as3nui.nativeExtensions.air.kinect.*;
	import com.as3nui.nativeExtensions.air.kinect.events.*;
	import com.as3nui.nativeExtensions.air.kinect.events.UserEvent;
	import com.as3nui.nativeExtensions.air.kinect.data.User;
	import com.as3nui.nativeExtensions.air.kinect.data.SkeletonBone;
	import com.as3nui.nativeExtensions.air.kinect.data.SkeletonJoint;
	
	
	
	public class VideoPlayer extends MovieClip {
		
		// todo cargado
		private var ready:Boolean=false;
		// videos
		private var video:Video=null;
		private var ns:NetStream=null;
		private var videoPlaying:Boolean=false;
		private var listaVideos:Array=new Array();
		private var ultimoVideo:Number=-1;
		
		// kinect
		private var device:Kinect=null;
		
		public function VideoPlayer() {
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE, init);
		}
		
		private function init(e:Event) {
			removeEventListener(Event.ADDED_TO_STAGE, init);
			
			if (!Capabilities.isDebugger) {
				Mouse.hide();
				stage.displayState=StageDisplayState.FULL_SCREEN_INTERACTIVE;
			}
			stage.scaleMode=StageScaleMode.EXACT_FIT;
			stage.align=flash.display.StageAlign.TOP_LEFT;
			
			// catch ESC for close
			stage.addEventListener(KeyboardEvent.KEY_DOWN, keyb);
			
			
			// videos
			var nc:NetConnection=new NetConnection();
			nc.connect(null); // local
			ns=new NetStream(nc);
			ns.addEventListener(NetStatusEvent.NET_STATUS, netStatus);
			ns.addEventListener(AsyncErrorEvent.ASYNC_ERROR, asyncErrorHandler);
			ns.client=this;
			ns.bufferTime=10;
			// video
			video=new Video(stage.stageWidth,stage.stageHeight);
			video.attachNetStream(ns);
			this.addChild(video);
			video.x=0;
			video.y=0;
			video.visible=false;
			
			// leer lista de archivos (carpeta)
			cargarLista();
			
			// preparar Kinect
			iniciarKinect();
			
			// todo listo
			ready=true;
		}
		
		private function cargarLista() {
			// carga todas las rutas de la carpeta que sean videos, en una lista
			listaVideos=new Array();	// vaciar lista
			
			var dir:File=new File(File.applicationDirectory.nativePath).resolvePath("videos");
			if (!dir.exists) dir.createDirectory();
			var files:Array=dir.getDirectoryListing();
			for (var i:Number=0;i<files.length;i++) {
				//trace((files[i] as File).name);
				if ((files[i] as File).extension=="mov") {
					//trace("   aceptado como video");
					listaVideos.push((files[i] as File).nativePath);
				}
			}
			ultimoVideo=-1;	// que comience desde el inicio
		}
		
		private function lanzarVideo() {
			// si no hay video actual ya enmarcha... (!videoPlaying)
			if (!videoPlaying && listaVideos.length>0) {
				videoPlaying=true;
				// carga el siguiente video de la lista/carpeta
				ultimoVideo++;
				if (ultimoVideo>=listaVideos.length) ultimoVideo=0;
				var videoUrl:String=listaVideos[ultimoVideo];
				// y lanza el video (videoPlaying=true)
				ns.play(videoUrl);
				video.visible=true;
			}
		}

		private function comprobarEspectadores() {
			// comprueba si actualmente hay alguien delante
			if (device!=null && device.users.length>0) {
				// SI: lanzarVideo
				lanzarVideo();
			}
		}
		
		// ---------------------------------------------------------------------------------- Kinect		
		
		public function iniciarKinect() {
			// desconectar kinect al cerrar la app
			this.addEventListener(Event.CLOSING, appClosing, false, 0, true);
			
			// Kinect Init
			if (Kinect.isSupported()) {
				trace("Iniciando Kinect...");
				device=Kinect.getDevice();
				var settings:KinectSettings=new KinectSettings();
				settings.skeletonEnabled=true;
				//settings.rgbEnabled=true;
				//settings.rgbResolution=new Point(this.camW,this.camH);
				//settings.userMaskEnabled=true;
				//settings.userMaskResolution=new Point(640/(2*fer_escalar), 480/(2*fer_escalar)); // mitad que color
			
				//device.addEventListener(CameraImageEvent.RGB_IMAGE_UPDATE, camRgbUpdate);
				//device.addEventListener(UserEvent.USERS_MASK_IMAGE_UPDATE, camMaskUpdate);
				
				//settings.skeletonEnabled=true;
				
				device.addEventListener(UserEvent.USERS_ADDED, playerEnters);
				//device.addEventListener(UserEvent.USERS_REMOVED, playerExits);
				device.start(settings);
				trace("Kinect iniciada");
			} else {
				trace("no kinect");
			}
				
		}
		
		public function appClosing(e:Event) {
			if (device!=null) {
				trace("finalizando kinect");
				device.stop();
				//device.removeEventListener(UserEvent.USERS_MASK_IMAGE_UPDATE, camUpdate);
				//device.removeEventListener(CameraImageEvent.RGB_IMAGE_UPDATE, camRgbUpdate);
				//stage.removeEventListener(Event.ENTER_FRAME, camUpdate);
				device.removeEventListener(UserEvent.USERS_ADDED, playerEnters);
				//device.removeEventListener(UserEvent.USERS_REMOVED, playerExits);
				device.dispose();
			}
		}
		
		public function playerEnters(event:UserEvent=null) {
			this.comprobarEspectadores();
			/*
			for each (var u:User in event.users) {
				this.usuarios[u.userID]=u;
				trace("enter: "+u.userID);
			}
			//*/
		}
		
		/*
		public function playerExits(event:UserEvent=null) {
			for each (var u:User in event.users) {
				this.usuarios[u.userID]=null;
				//this.globos[u.userID]=null;
				trace("exits: "+u.userID);
			}
		}
		//*/
		
		// ---------------------------------------------------------------------------------- KEYB
		public function keyb(e:KeyboardEvent) {
			if (e.keyCode==Keyboard.ESCAPE) {
				NativeApplication.nativeApplication.activeWindow.close();
			}
			if (e.keyCode==Keyboard.R) {
				// recarga la lista de videos
				cargarLista();
			}
			// solo en Debug
			if (Capabilities.isDebugger) {
				// SIMULAR PRESENCIA
				if (e.keyCode==Keyboard.SPACE) lanzarVideo();
			}
			
		}
		
		// ---------------------------------------------------------------------------------- TOOLS
		private function getExtension($url:String):String
		{
			var extension:String = $url.substring($url.lastIndexOf(".")+1, $url.length);
			return extension;
		}
		
		
		// ---------------------------------------------------------------------------------- VIDEOS
			// ================================================= METADATAS ===============================
		public function onXMPData(infoObject:Object):void {}
		public function asyncErrorHandler(event:AsyncErrorEvent):void {
			trace("asyncErrorHandler: "+event.text);  // this will handle any errors with video playback  
		}
		public function onMetaData(newMeta:Object):void {  
			//trace("Metadata: duration=" + newMeta.duration + " width=" + newMeta.width + " height=" + newMeta.height + " framerate=" + newMeta.framerate);  // traces what it says  
		}
		public function onPlayStatus(status:Object):void {}
		function netStatus(event:NetStatusEvent):void  { 
			//trace(event.info.code);  // this will handle any events that are fired when the video is playing back  
			switch(event.info.code)  //  switch statement to handle the various events with the NetConnection  
			{  
				case "NetStream.Play.StreamNotFound": //error if stream file not found in location specified
					trace("  ERR: Stream not found... inmediate new content loading");
					// intentemoslo con el siguiente video de la lista
					videoPlaying=video.visible=false;
					lanzarVideo();
				break;
				/*/
				case "NetStream.Buffer.Full":  //  when our buffer is full fire the code below  
				break;  
				case "NetStream.Buffer.Empty":  //  when our buffer is empty fire the code below   
				break;  
				case "NetStream.Play.Start":  //  when our video starts playing we fire the code below  
				break; 
				case "NetStream.Seek.Notify":  // when you seek with the scrubber it sends a notify signal of the time  
				break;  
				case "NetStream.Seek.InvalidTime":  // when you release the scrubber ahead of the video that has been loaded, you get this error.  it will jump you back to the last frame that has been loaded  
				break;  
				case "NetStream.Buffer.Flush":
				break;
				//*/
				case "NetStream.Play.Stop":  // when you reach the end of the video  
					videoPlaying=video.visible=false; // permitir lanzar nuevo video
					comprobarEspectadores();					
				break;  
			}  
		} 
		// ================================================= METADATAS ===============================
		
		
		
	}
	
}
