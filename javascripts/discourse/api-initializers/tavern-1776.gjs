import { apiInitializer } from "discourse/lib/api";
import TavernBanner from "../components/tavern-banner.gjs";
import TavernBannerSign from "../components/tavern-banner-sign.gjs";
import TavernMotto from "../components/tavern-motto.gjs";

export default apiInitializer((api) => {
  // With Discourse's welcome banner on: add the motto and the hanging sign to it.
  api.renderInOutlet("welcome-banner-below-headline", TavernMotto);
  api.renderInOutlet("welcome-banner-below-input", TavernBannerSign);

  // With it off: the theme's own notice, above the navigation row.
  api.renderInOutlet("discovery-list-controls-above", TavernBanner);
});
