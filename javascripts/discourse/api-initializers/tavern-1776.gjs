import { apiInitializer } from "discourse/lib/api";
import TavernBanner from "../components/tavern-banner.gjs";
import TavernBannerSign from "../components/tavern-banner-sign.gjs";
import TavernLogo from "../components/tavern-logo.gjs";
import TavernMotto from "../components/tavern-motto.gjs";
import TavernRoomsHeading from "../components/tavern-rooms-heading.gjs";

export default apiInitializer((api) => {
  // Header: the star-ring mark and gilt title in place of the site logo.
  if (settings.use_tavern_logo) {
    api.renderInOutlet("home-logo-contents", TavernLogo);
  }

  // With Discourse's welcome banner on: put the notice and the hanging sign in it.
  api.renderInOutlet("welcome-banner-below-headline", TavernMotto);
  api.renderInOutlet("welcome-banner-below-input", TavernBannerSign);

  // With it off: the theme's own notice, above the navigation row.
  api.renderInOutlet("discovery-list-controls-above", TavernBanner);

  // Categories page: "The Rooms of the House" heading above the list.
  api.renderInOutlet("above-discovery-categories", TavernRoomsHeading);
});
