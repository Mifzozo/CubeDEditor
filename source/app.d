import std.process : Config;
import std.process : execute;
import std.stdio;
import std.string;
import webview;
//import tinyfiledialogs; old shit
import std.json : parseJSON;

public bool Debug = true;

//add project creation button. Add module pipeline. Rendering?????

extern(C) void onExternalCall(string seq, string req, void* arg)
{
	auto json = parseJSON(req);
	string action = json[0].str; 
    writeln("got: ", action);
    update(action);
    auto wv = cast(WebView*) arg;
    if (wv !is null)
		wv.ret(seq, 0, `""`); 
}

void main(string[] args)
{
	if (args != null && args.length > 1)
	{
		if (args[1] == "--debugMode")
			Debug = true;
	}
	writeln(Debug); //arguments test
	
    WebView wv = WebView(Debug, null);
    wv.setTitle("D3 Editor");
    wv.setSize(1280, 720, WindowSizeHint.None);
    //const char* path = tinyfd_selectFolderDialog("Select Project Root","");
	/*if (path == "")
	//	return;
	else*/
	
	// replace with better ui lib!!!!!
	//!!!!
	string fileUrl = "file://" ~ "/home/fff/Downloads/sssss.html"; // repalce with dynamic path + copyfiles in dub.json
	//hello! if someone is reading ts
    wv.navigate(fileUrl );
    wv.bind("external", &onExternalCall, &wv);
    wv.run();
}

 void update(string action)
{
	if (action == "dub_run_ldc2")
	{
		writeln("test");
		/*try {		
			auto compile = execute(["dub", "run", "--compiler=gdc"], null, Config.none, size_t.max, r"/home/fff/Projects/CubeD/");
			if (compile.status != 0) 
				writeln("Compilation failed:\n", compile.output);		
		}
		catch (Exception e) {
			writeln(e.msg);
		}*/
	}
}
