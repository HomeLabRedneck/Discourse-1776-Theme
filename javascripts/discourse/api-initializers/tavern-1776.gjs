import { apiInitializer } from "discourse/lib/api";
import TavernBanner from "../components/tavern-banner.gjs";

export default apiInitializer((api) => {
  api.renderInOutlet("discovery-list-container-top", TavernBanner);
});
