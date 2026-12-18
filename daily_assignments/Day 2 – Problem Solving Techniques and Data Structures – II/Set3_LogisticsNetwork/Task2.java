import java.util.HashMap;
import java.util.HashSet;

public class Task2 {

    public static void main(String[] args) {
        HashMap<String, String> parcels = new HashMap<>();
        parcels.put("TRK-1001", "In Transit at BOM");
        parcels.put("TRK-1002", "Out for Delivery at BLR");
        parcels.put("TRK-1003", "Sorted at DEL");

        System.out.println("Lookup TRK-1002: " + parcels.get("TRK-1002"));

        String[][] scans = {
            {"TRK-1001", "DEL"},
            {"TRK-1001", "BOM"},
            {"TRK-1002", "BLR"},
            {"TRK-1001", "BOM"},
            {"TRK-1003", "DEL"},
            {"TRK-1002", "BLR"}
        };

        HashSet<String> seen = new HashSet<>();
        for (int i = 0; i < scans.length; i++) {
            String key = scans[i][0] + "_" + scans[i][1];
            if (!seen.add(key)) {
                System.out.println("Scanned twice at same hub: " + scans[i][0] + " at " + scans[i][1]);
            }
        }
    }
}

/*
output
Lookup TRK-1002: Out for Delivery at BLR
Scanned twice at same hub: TRK-1001 at BOM
Scanned twice at same hub: TRK-1002 at BLR

we need fast parcel status lookup so i stored tracking numbers inside a hash map
to catch parcels scanned twice at the same hub i combined tracking id and hub code in a hash set
if adding that pair fails we immediately know the parcel was scanned twice at that same hub
*/
