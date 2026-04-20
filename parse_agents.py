import json

def parse_agents():
    try:
        with open("agent_marketplace_data.json", "r", encoding="utf-8") as f:
            data = json.load(f)
            
        resources = data.get("resources", [])
        
        with open("agent_summary.txt", "w", encoding="utf-8") as out:
            for idx, r in enumerate(resources, 1):
                name = r.get("name", "Unknown")
                desc = r.get("description", "No description")
                out.write(f"--- {idx}. {name} ---\n")
                out.write(f"Description: {desc[:200]}...\n")
                
                skills = r.get("skills", [])
                out.write(f"Skills ({len(skills)}):\n")
                for s in skills:
                    out.write(f"  - {s.get('name')} (Tags: {', '.join(s.get('tags', []))})\n")
                out.write("\n")
                
        print(f"Successfully summarized {len(resources)} Agents into agent_summary.txt")
    except Exception as e:
        print(f"Error: {e}")

if __name__ == "__main__":
    parse_agents()
