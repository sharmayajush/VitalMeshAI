import json

def parse_mcps():
    try:
        with open("mcp_marketplace_data.json", "r", encoding="utf-8") as f:
            data = json.load(f)
            
        resources = data.get("resources", [])
        
        with open("mcp_summary.txt", "w", encoding="utf-8") as out:
            for idx, r in enumerate(resources, 1):
                name = r.get("name", "Unknown")
                desc = r.get("description", "No description")
                out.write(f"--- {idx}. {name} ---\n")
                out.write(f"Description: {desc[:300]}...\n")
                
                tools = r.get("tools", [])
                out.write(f"Tools ({len(tools)}):\n")
                for t in tools:
                    out.write(f"  - {t.get('name')}\n")
                out.write("\n")
                
        print(f"Successfully summarized {len(resources)} MCPs into mcp_summary.txt")
    except Exception as e:
        print(f"Error: {e}")

if __name__ == "__main__":
    parse_mcps()
