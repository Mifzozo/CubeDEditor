import essentials;
public import webview;
//import tinyfiledialogs; old shit
version (Windows)
	public import core.sys.windows.windows : GetConsoleWindow, ShowWindow, SW_HIDE;


public bool debugMode = false;
public static WebView wv;
//add project creation button. Add module pipeline. Rendering?????

extern(C) void onExternalCall(string seq, string req, void* arg)
{
	auto wv = cast(WebView*)arg;
	auto json = parseJSON(req);
	string action = json[0].str; 
    writeln("got: ", action);
    if (action == "getConfig") 
    {
        try {
			    string appDir = thisExePath().dirName();
			string filePath = buildPath(appDir, "html/config.ini");
            string content = exists(filePath) ? readText(filePath) : "";
            wv.ret(seq, 0, JSONValue(content).toString());
            writeln("parsed");
        } catch (Exception e) {
            writeln("error");
            wv.ret(seq, 0, `""`);
        }
        return;
    }
    update(action);
	wv.ret(seq, 0, `""`); 
}


void main(string[] args)
{
	if (args != null && args.length > 1)
	{
		if (args[1] == "--debugMode")
			debugMode = true;
	}
	writeln(debugMode); //arguments test
	version(Windows) {
		if (!debugMode) {
			if (auto hwnd = GetConsoleWindow()) 
				ShowWindow(hwnd, SW_HIDE);
		}
	}
    wv = WebView(debugMode, null);
    wv.setTitle("D3 Editor");
    wv.setSize(1280, 720, WindowSizeHint.None);
    //const char* path = tinyfd_selectFolderDialog("Select Project Root","");
	/*if (path == "")
	//	return;
	else*/
	
	// replace with better ui lib!!!!!
	//!!!!

    string appDir = thisExePath().dirName();
    string filePath = buildPath(appDir, "html/page.html");
	string fileUrl = "file://" ~ filePath;
	//hello! if someone is reading ts
	 wv.bind("callD", &onExternalCall, &wv);
    wv.navigate(fileUrl );
    wv.run();
}

 void update(string action)
{
	if (action == "dub_run_ldc2")
	{
		writeln("test");
		/*try {		
			auto compile = execute(["cmd", "/c", "chcp 65001 > nul", "&&", "dub", "run", "--compiler", "=", "ldc2"], null, Config.none, size_t.max, r"C:\Users\БИБИК\source\repos\CubeD\");
			if (compile.status != 0) 
				writeln("Compilation failed:\n", compile.output);		
		}
		catch (Exception e) {
			writeln(e.msg);
		}*/
		try {	
		    string workDir = `file dir located in cbd.txt in bin folder`;
			string cmd = `start "" cmd /c "chcp 65001 > nul && dub run --compiler=ldc2"`;

			auto res = spawnShell(
				cmd,
				null,        
				Config.none, 
				workDir      
			);

		} catch (Exception e)
			writeln(e.msg);
			
			/*executeShell for builds
			 *     if (res.status == 0) {
        writeln("Compiled:\n", res.output);
    } else {
        writeln("Error:\n", res.output); can't be called from spawnShell
    } */
	}
}
