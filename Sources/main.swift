import Cocoa
import WebKit
import UniformTypeIdentifiers
final class App: NSObject, NSApplicationDelegate, WKScriptMessageHandler, WKUIDelegate, WKNavigationDelegate, NSWindowDelegate {
 var english:Bool { let v=UserDefaults.standard.string(forKey:"dlLanguage") ?? "auto"; return v == "en" || (v == "auto" && !(Locale.preferredLanguages.first ?? "en").hasPrefix("fr")) }
 func tr(_ s:String)->String { english ? (["Quitter Dither Lab":"Quit Dither Lab","Fichier":"File","Nouveau projet":"New project","Fermer le projet":"Close project","Importer…":"Import…","Ouvrir projet…":"Open project…","Enregistrer projet":"Save project","Enregistrer sous…":"Save as…","Exporter…":"Export…","Édition":"Edit","Annuler":"Cancel","Rétablir":"Redo","Affichage":"View","Taille réelle":"Actual size","Adapter à la fenêtre":"Fit to window","Agrandir":"Zoom in","Réduire":"Zoom out","Calibrer avec Illustrator…":"Calibrate with Illustrator…","Basculer en plein écran":"Toggle full screen","Réglages…":"Settings…","Enregistrer":"Save","Ne pas enregistrer":"Don’t save","Valider":"Confirm","Continuer":"Continue","Projet non enregistré":"Unsaved project","Enregistrer les modifications avant de fermer ?":"Save changes before closing?","Enregistrer les modifications avant de quitter ?":"Save changes before quitting?","Exporter":"Export"][s] ?? s) : s }
 func webView(_ webView:WKWebView,didFinish navigation:WKNavigation!){web.evaluateJavaScript("window.dlSetLanguage('\(english ? "en" : "fr")')")}
 @objc func showSettings(){web.evaluateJavaScript("window.dlCurrentTheme()") { value,_ in self.settingsDialog(value as? String ?? "lime") }}
 func settingsDialog(_ current:String){
  let a=NSAlert();a.messageText=english ? "Dither Lab Settings" : "Réglages de Dither Lab"
  let panel=NSView(frame:NSRect(x:0,y:0,width:350,height:116))
  let language=NSPopUpButton(frame:NSRect(x:175,y:82,width:175,height:26));language.addItems(withTitles:["Automatic / Système","Français","English"]);let codes=["auto","fr","en"];language.selectItem(at:codes.firstIndex(of:UserDefaults.standard.string(forKey:"dlLanguage") ?? "auto") ?? 0)
  let theme=NSPopUpButton(frame:NSRect(x:175,y:44,width:175,height:26));theme.addItems(withTitles:["Graphite / Lime","Graphite / Orange","Graphite / Bordeaux","Graphite / Neutral"]);let themes=["lime","orange","bordeaux","neutral"];theme.selectItem(at:themes.firstIndex(of:current) ?? 0)
  for (label,y) in [(english ? "Language" : "Langue",82),(english ? "Theme" : "Thème",44)] {let l=NSTextField(labelWithString:label);l.frame=NSRect(x:0,y:y,width:170,height:24);panel.addSubview(l)}
  let full=NSButton(checkboxWithTitle:english ? "Launch in full screen" : "Ouvrir en plein écran",target:nil,action:nil);full.frame=NSRect(x:0,y:5,width:350,height:25);full.state=(UserDefaults.standard.object(forKey:"dlNativeFullScreen")==nil || UserDefaults.standard.bool(forKey:"dlNativeFullScreen")) ? .on : .off
  panel.addSubview(language);panel.addSubview(theme);panel.addSubview(full);a.accessoryView=panel;a.addButton(withTitle:"OK");a.addButton(withTitle:tr("Annuler"));a.beginSheetModal(for:window){r in guard r == .alertFirstButtonReturn else{return};UserDefaults.standard.set(codes[max(0,language.indexOfSelectedItem)],forKey:"dlLanguage");UserDefaults.standard.set(full.state == .on,forKey:"dlNativeFullScreen");self.buildMenus();self.web.evaluateJavaScript("window.dlSetLanguage('\(self.english ? "en" : "fr")');window.dlSetTheme('\(themes[max(0,theme.indexOfSelectedItem)])')")}
 }
 var projectURL: URL?
 var dirty = false
 var quitting = false
 var closing = false
 var window: NSWindow!
 var web: WKWebView!
 func applicationDidFinishLaunching(_ notification: Notification) {
  let config = WKWebViewConfiguration()
  config.userContentController.add(self, name: "save")
  config.userContentController.add(self, name: "project")
  config.userContentController.add(self, name: "presets")
  config.userContentController.add(self, name: "batchSave")
  web = WKWebView(frame: .zero, configuration: config)
  web.uiDelegate = self; web.navigationDelegate = self
  window = NSWindow(contentRect: NSRect(x:0,y:0,width:1400,height:900), styleMask:[.titled,.closable,.miniaturizable,.resizable], backing:.buffered,defer:false)
  window.delegate = self; window.title = "Dither Lab 2.1"; window.minSize = NSSize(width:900,height:550); window.contentView = web; window.center(); window.makeKeyAndOrderFront(nil)
  window.collectionBehavior.insert(.fullScreenPrimary)
  buildMenus()
  if let url = Bundle.main.url(forResource:"index",withExtension:"html") { web.loadFileURL(url,allowingReadAccessTo:url.deletingLastPathComponent()) }
  NSApp.activate(ignoringOtherApps:true)
  if UserDefaults.standard.object(forKey:"dlNativeFullScreen") == nil || UserDefaults.standard.bool(forKey:"dlNativeFullScreen") { DispatchQueue.main.async { [weak self] in guard let self = self, !self.window.styleMask.contains(.fullScreen) else {return}; self.window.toggleFullScreen(nil) } }
 }
 func buildMenus(){
  let menu = NSMenu(); let appItem = NSMenuItem(); menu.addItem(appItem); let appMenu = NSMenu(); appItem.submenu = appMenu; let settings = appMenu.addItem(withTitle:tr("Réglages…"),action:#selector(showSettings),keyEquivalent:","); settings.target=self; appMenu.addItem(withTitle:tr("Quitter Dither Lab"),action:#selector(NSApplication.terminate(_:)),keyEquivalent:"q")
  let fileItem = NSMenuItem(); menu.addItem(fileItem); let file = NSMenu(title:tr("Fichier")); fileItem.submenu = file; for (title,action,key) in [(tr("Nouveau projet"),#selector(closeProject),"n"),(tr("Fermer le projet"),#selector(closeProject),"w"),(tr("Importer…"),#selector(openImage),"i"),(tr("Ouvrir projet…"),#selector(openProject),"o"),(tr("Enregistrer projet"),#selector(saveProject),"s"),(tr("Enregistrer sous…"),#selector(saveAsProject),"S"),(tr("Exporter…"),#selector(exportPNG),"e")] { let item=file.addItem(withTitle:title,action:action,keyEquivalent:key);item.target=self;if key == "S" {item.keyEquivalentModifierMask=[.command,.shift]} }; let editItem = NSMenuItem(); menu.addItem(editItem); let edit = NSMenu(title:tr("Édition")); editItem.submenu = edit
  let undo = edit.addItem(withTitle:english ? "Undo" : "Annuler",action:#selector(undoEdit),keyEquivalent:"z"); undo.target = self
  let redo = edit.addItem(withTitle:tr("Rétablir"),action:#selector(redoEdit),keyEquivalent:"Z"); redo.target = self; redo.keyEquivalentModifierMask = [.command,.shift]
  let viewItem = NSMenuItem(); menu.addItem(viewItem); let viewMenu = NSMenu(title:tr("Affichage")); viewItem.submenu = viewMenu
  for (title, action, key) in [(tr("Taille réelle"), #selector(actualZoom), "1"), (tr("Adapter à la fenêtre"), #selector(fitZoom), "0"), (tr("Agrandir"), #selector(zoomIn), "+"), (tr("Réduire"), #selector(zoomOut), "-"), (tr("Calibrer avec Illustrator…"), #selector(calibrateZoom), "")] { let item = viewMenu.addItem(withTitle:title,action:action,keyEquivalent:key); item.target = self }
  let full = viewMenu.addItem(withTitle:tr("Basculer en plein écran"),action:#selector(toggleFullScreen),keyEquivalent:"f"); full.target = self; full.keyEquivalentModifierMask = [.control,.command]
  NSApp.mainMenu = menu
 }
 @objc func toggleFullScreen(){window.toggleFullScreen(nil)}
 func windowDidEnterFullScreen(_ notification: Notification){UserDefaults.standard.set(true,forKey:"dlNativeFullScreen")}
 func windowDidExitFullScreen(_ notification: Notification){UserDefaults.standard.set(false,forKey:"dlNativeFullScreen")}
 @objc func actualZoom(){web.evaluateJavaScript("window.dlViewCommand('actual')")}
 @objc func fitZoom(){web.evaluateJavaScript("window.dlViewCommand('fit')")}
 @objc func zoomIn(){web.evaluateJavaScript("window.dlViewCommand('in')")}
 @objc func zoomOut(){web.evaluateJavaScript("window.dlViewCommand('out')")}
 @objc func calibrateZoom(){web.evaluateJavaScript("window.dlViewCommand('calibrate')")}
 @objc func undoEdit(){web.evaluateJavaScript("window.dlUndo()") }
 @objc func redoEdit(){web.evaluateJavaScript("window.dlRedo()") }
 @objc func openImage(){web.evaluateJavaScript("document.getElementById('open').click()")}
 @objc func openProject(){web.evaluateJavaScript("document.getElementById('projectOpen').click()")}
 @objc func saveProject(){web.evaluateJavaScript("window.dlSaveProject(false)")}
 @objc func saveAsProject(){web.evaluateJavaScript("window.dlSaveProject(true)")}
 @objc func closeProject(){
  guard !closing && !quitting else{return}
  web.evaluateJavaScript("window.dlCanClose()") {v,e in
   guard e == nil, v as? Bool == true else{return}
   self.web.evaluateJavaScript("window.dlIsDirty()") {v,e in
    guard e == nil,let changed=v as? Bool else{return}
    if !changed {self.finishClose();return}
    let a=NSAlert();a.messageText=self.tr("Enregistrer les modifications avant de fermer ?");a.addButton(withTitle:self.tr("Enregistrer"));a.addButton(withTitle:self.tr("Ne pas enregistrer"));a.addButton(withTitle:self.tr("Annuler"))
    self.closing=true
    a.beginSheetModal(for:self.window){r in
     if r == .alertFirstButtonReturn {self.web.evaluateJavaScript("window.dlSaveProject(false)"){v,e in if e != nil || v as? Bool != true {self.closing=false}}}
     else if r == .alertSecondButtonReturn {self.finishClose()} else {self.closing=false}
    }
   }
  }
 }
 func finishClose(){closing=true;do{try clearRecovery();projectURL=nil;dirty=false;window.isDocumentEdited=false;web.evaluateJavaScript("window.dlCloseProject()") {_,_ in self.closing=false}}catch{closing=false;presetCallback("dlProjectError",error.localizedDescription)}}
 func windowShouldClose(_ sender:NSWindow)->Bool { closeProject();return false }
 @objc func exportPNG(){web.evaluateJavaScript("document.getElementById('export').click()")}
 func webView(_ webView: WKWebView, runJavaScriptTextInputPanelWithPrompt prompt: String, defaultText: String?, initiatedByFrame frame: WKFrameInfo, completionHandler: @escaping (String?) -> Void) { let a=NSAlert(); a.messageText=prompt; let field=NSTextField(frame:NSRect(x:0,y:0,width:220,height:24)); field.stringValue=defaultText ?? ""; a.accessoryView=field; a.addButton(withTitle:tr("Valider")); a.addButton(withTitle:tr("Annuler")); a.beginSheetModal(for:window){r in completionHandler(r == .alertFirstButtonReturn ? field.stringValue : nil)} }
 func applicationShouldTerminateAfterLastWindowClosed(_ sender:NSApplication)->Bool {true}
 func webView(_ webView: WKWebView, runOpenPanelWith parameters: WKOpenPanelParameters, initiatedByFrame frame: WKFrameInfo, completionHandler: @escaping ([URL]?) -> Void) { let p=NSOpenPanel(); p.allowsMultipleSelection=parameters.allowsMultipleSelection; p.canChooseDirectories=false; p.beginSheetModal(for:window){r in completionHandler(r == .OK ? p.urls : nil)} }
 func webView(_ webView: WKWebView, runJavaScriptAlertPanelWithMessage message:String, initiatedByFrame frame:WKFrameInfo, completionHandler:@escaping ()->Void){let a=NSAlert();a.messageText=message;a.beginSheetModal(for:window){_ in completionHandler()}}
 func webView(_ webView: WKWebView, runJavaScriptConfirmPanelWithMessage message:String, initiatedByFrame frame:WKFrameInfo, completionHandler:@escaping (Bool)->Void){let a=NSAlert();a.messageText=message;a.addButton(withTitle:tr("Continuer"));a.addButton(withTitle:tr("Annuler"));a.beginSheetModal(for:window){r in completionHandler(r == .alertFirstButtonReturn)}}
 func recoveryURL() throws -> URL {
  let root=try FileManager.default.url(for:.applicationSupportDirectory,in:.userDomainMask,appropriateFor:nil,create:true).appendingPathComponent("Dither Lab/Recovery",isDirectory:true)
  try FileManager.default.createDirectory(at:root,withIntermediateDirectories:true)
  return root.appendingPathComponent("Current.dlab")
 }
 func clearRecovery() throws {let url=try recoveryURL();if FileManager.default.fileExists(atPath:url.path){try FileManager.default.removeItem(at:url)}}
 func finishQuit(_ ok:Bool){quitting=false;NSApp.reply(toApplicationShouldTerminate:ok)}
 func applicationShouldTerminate(_ sender:NSApplication)->NSApplication.TerminateReply {
  if quitting {return .terminateLater};quitting=true
  web.evaluateJavaScript("window.dlIsDirty()") { value,error in
   guard error == nil,let changed=value as? Bool else {self.finishQuit(false);return}
   if !changed {do{try self.clearRecovery();self.finishQuit(true)}catch{self.finishQuit(false)};return}
   let a=NSAlert();a.messageText=self.tr("Projet non enregistré");a.informativeText=self.tr("Enregistrer les modifications avant de quitter ?");a.addButton(withTitle:self.tr("Enregistrer"));a.addButton(withTitle:self.tr("Ne pas enregistrer"));a.addButton(withTitle:self.tr("Annuler"))
   let r=a.runModal();if r == .alertFirstButtonReturn {self.web.evaluateJavaScript("window.dlSaveProject(false)") {v,e in if e != nil || v as? Bool != true {self.finishQuit(false)}}}else if r == .alertSecondButtonReturn {do{try self.clearRecovery();self.finishQuit(true)}catch{self.finishQuit(false)}}else{self.finishQuit(false)}
  };return .terminateLater
 }
 func handleProject(_ message:WKScriptMessage){
  guard let b=message.body as? [String:String],let op=b["op"] else{return}
  if op == "dirty" {dirty=b["value"] == "1";window.isDocumentEdited=dirty;return}
  do {
   let root=try FileManager.default.url(for:.applicationSupportDirectory,in:.userDomainMask,appropriateFor:nil,create:true).appendingPathComponent("Dither Lab/Recovery",isDirectory:true)
   try FileManager.default.createDirectory(at:root,withIntermediateDirectories:true)
   let url=root.appendingPathComponent("Current.dlab")
   switch op {
   case "read": presetCallback("dlRecovery",FileManager.default.fileExists(atPath:url.path) ? (try String(contentsOf:url,encoding:.utf8)) as Any : NSNull())
   case "clear": if FileManager.default.fileExists(atPath:url.path){try FileManager.default.removeItem(at:url)}
   case "auto": if !closing && !quitting, let json=b["json"] {try Data(json.utf8).write(to:url,options:.atomic)}
   case "open":
    let p=NSOpenPanel();p.allowedContentTypes=[UTType(filenameExtension:"dlab") ?? .data];p.allowsMultipleSelection=false;p.beginSheetModal(for:window){r in guard r == .OK,let dest=p.url else{return};do{let raw=try String(contentsOf:dest,encoding:.utf8);self.presetCallback("dlNativeOpen",["raw":raw,"path":dest.path])}catch{self.presetCallback("dlProjectError",error.localizedDescription)}}
   case "opened": if let path=b["path"] {projectURL=URL(fileURLWithPath:path);try clearRecovery()}
   case "save":
    guard let json=b["json"] else{return}
    func write(_ dest:URL){do{try Data(json.utf8).write(to:dest,options:.atomic);self.projectURL=dest;try self.clearRecovery();NSDocumentController.shared.noteNewRecentDocumentURL(dest);self.presetCallback("dlProjectSaved",true);if self.quitting {self.finishQuit(true)};if self.closing {self.finishClose()}}catch{self.presetCallback("dlProjectSaved",false);self.presetCallback("dlProjectError",error.localizedDescription);if self.quitting {self.finishQuit(false)};self.closing=false}}
    if b["as"] != "1",let dest=projectURL {write(dest)}else{let p=NSSavePanel();p.nameFieldStringValue=projectURL?.lastPathComponent ?? "Dither-Lab.dlab";p.beginSheetModal(for:window){r in guard r == .OK,let dest=p.url else{self.presetCallback("dlProjectSaved",false);if self.quitting {self.finishQuit(false)};self.closing=false;return};write(dest)}}
   default: break
   }
  }catch{presetCallback("dlProjectError",error.localizedDescription)}
 }
 func presetCallback(_ name: String, _ value: Any) {
  guard let data = try? JSONSerialization.data(withJSONObject: [value]), let json = String(data:data,encoding:.utf8) else { return }
  web.evaluateJavaScript("window." + name + "(" + json + "[0])")
 }
 func handlePresets(_ message: WKScriptMessage) {
  guard let body = message.body as? [String:String], let op = body["op"] else { return }
  do {
   let root = try FileManager.default.url(for:.applicationSupportDirectory,in:.userDomainMask,appropriateFor:nil,create:true).appendingPathComponent("Dither Lab/Presets",isDirectory:true)
   try FileManager.default.createDirectory(at:root,withIntermediateDirectories:true)
   let url = root.appendingPathComponent("Library.json")
   if op == "read" {
    if FileManager.default.fileExists(atPath:url.path) { presetCallback("dlPresetsLoaded",try String(contentsOf:url,encoding:.utf8)) }
    else { presetCallback("dlPresetsLoaded",NSNull()) }
   } else if op == "write", let json = body["json"], let data = json.data(using:.utf8) {
    guard (try JSONSerialization.jsonObject(with:data)) is [String:Any] else { return }
    try data.write(to:url,options:.atomic)
   }
  } catch { presetCallback("dlPresetsError",error.localizedDescription) }
 }
 func userContentController(_ userContentController:WKUserContentController,didReceive message:WKScriptMessage){if message.name == "project" {handleProject(message);return};if message.name == "presets" { handlePresets(message); return }; if message.name == "batchSave" { guard let files=message.body as? [[String:String]] else{return}; if files.count == 1, let f=files.first, let name=f["name"], let encoded=f["data"], let data=Data(base64Encoded:encoded) { let save=NSSavePanel();save.nameFieldStringValue=(name as NSString).lastPathComponent;save.canCreateDirectories=true;if let type=UTType(filenameExtension:(name as NSString).pathExtension){save.allowedContentTypes=[type]};save.beginSheetModal(for:window){r in guard r == .OK,let url=save.url else{return};do{try data.write(to:url,options:.atomic);NSWorkspace.shared.activateFileViewerSelecting([url])}catch{let a=NSAlert(error:error);a.runModal()}};return };let p=NSOpenPanel();p.canChooseDirectories=true;p.canChooseFiles=false;p.canCreateDirectories=true;p.prompt=tr("Exporter");p.beginSheetModal(for:window){r in guard r == .OK,let folder=p.url else{return};do{let dest=folder.appendingPathComponent("Dither Lab-"+String(UUID().uuidString.prefix(8)),isDirectory:true);try FileManager.default.createDirectory(at:dest,withIntermediateDirectories:false);for f in files{guard let name=f["name"],let encoded=f["data"],let data=Data(base64Encoded:encoded) else{continue};try data.write(to:dest.appendingPathComponent((name as NSString).lastPathComponent),options:.atomic)};NSWorkspace.shared.activateFileViewerSelecting([dest])}catch{let a=NSAlert(error:error);a.runModal()}};return };guard let body=message.body as? [String:String],let name=body["name"],let encoded=body["data"],let data=Data(base64Encoded:encoded) else{return};let p=NSSavePanel();p.nameFieldStringValue=name;p.beginSheetModal(for:window){r in guard r == .OK,let url=p.url else{return};do{try data.write(to:url,options:.atomic)}catch{let a=NSAlert(error:error);a.runModal()}}}
}
let app=NSApplication.shared; let delegate=App(); app.delegate=delegate; app.setActivationPolicy(.regular); app.run()
