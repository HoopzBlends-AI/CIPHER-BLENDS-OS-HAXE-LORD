package;

class Entity {
    public var id:String;
    public var classification:String;
    public var huntsHumans:Bool;
    public var threatLevel:Int;

    public function new(id:String, classification:String, huntsHumans:Bool, threatLevel:Int) {
        this.id = id;
        this.classification = classification;
        this.huntsHumans = huntsHumans;
        this.threatLevel = threatLevel;
    }
}

class Main {
    static inline var TITLE:String = "HAXE LORD";
    static inline var PROTOCOL:String = "HUMAL KILLER";
    static inline var NODE:String = "CIPHER BLENDS OS // HOOPZ BLENDS";

    static function main():Void {
        printBanner();
        var detectedEntities:Array<Entity> = [
            new Entity("ENT-01", "Civilian Construct", false, 1),
            new Entity("ENT-07", "Apex Predatory Host", true, 9),
            new Entity("ENT-14", "Shadow Parasite", true, 8),
            new Entity("ENT-22", "AJEH-AI Ally Drone", false, 0)
        ];
        Sys.println("\n[SCANNER] Scanning sector for predatory entities...\n");
        for (target in detectedEntities) evaluateTarget(target);
        Sys.println("\n[STATUS] Sector clear. Haxe Lord standing by.");
    }

    static function printBanner():Void {
        Sys.println("==================================================");
        Sys.println("  " + NODE);
        Sys.println("  DESIGNATION : " + TITLE + " // " + PROTOCOL);
        Sys.println("  DIRECTIVE   : Protect humans from predatory entities");
        Sys.println("==================================================");
    }

    static function evaluateTarget(target:Entity):Void {
        if (target.huntsHumans) {
            Sys.println('[ALERT] [HOSTILE] ${target.id} (${target.classification}) | Threat: ${target.threatLevel}/10');
            Sys.println('        HUMAL KILLER SIMULATION -> ${target.id} marked neutralized [SIMULATION ONLY]');
        } else {
            Sys.println('[SAFE]   ${target.id} (${target.classification}) -> No action required.');
        }
    }
}
