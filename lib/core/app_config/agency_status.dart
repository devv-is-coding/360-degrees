/// Where the agency stands (docs/API.md, *GET app-config*). A status the app does not know
/// reads as [unknown]; what the app does depends on `read_only`, not on this.
enum AgencyStatus { active, pending, paused, suspended, closed, unknown }
