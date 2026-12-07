
package src.main;

#if macro
import haxe.macro.Context;
import haxe.macro.Expr;
import sys.io.File;
#end

class Macros {
    public static macro function include(file:String):Expr {
        var content = File.getContent(file);

        return Context.parseInlineString(
            "{\n" + content + "\n}",
            Context.currentPos()
        );
    }
}
