import { apiInitializer } from "discourse/lib/api";
import GbifCategoryBoxFooter from "../components/gbif-category-box-footer";
import GbifCategoryChips from "../components/gbif-category-chips";
import GbifHeaderLinks from "../components/gbif-header-links";
import GbifHomeFeed from "../components/gbif-home-feed";
import GbifIntroLede from "../components/gbif-intro-lede";

export default apiInitializer("1.8.0", (api) => {
  // The GBIF Forum pill replaces the main and mobile logos. The small square
  // logo (shown in the header while scrolling a topic) is left alone.
  const logo = settings.theme_uploads?.forum_logo;
  if (logo) {
    api.registerValueTransformer("home-logo-image-url", ({ value, context }) =>
      context?.name === "logo" || context?.name === "mobile_logo" ? logo : value
    );
  }

  // Welcome banner: a muted lede under the headline, category chips under the search
  api.renderInOutlet("welcome-banner-below-headline", GbifIntroLede);
  api.renderInOutlet("welcome-banner-below-input", GbifCategoryChips);

  // Category cards: topic count and a "Browse" link at the foot of each card
  api.renderInOutlet("category-box-below-each-category", GbifCategoryBoxFooter);

  // Homepage: latest topics and the Data Blog strip below the categories
  api.renderInOutlet("below-discovery-categories", GbifHomeFeed);

  // Header: links to the rest of the GBIF family
  api.renderInOutlet("before-header-panel", GbifHeaderLinks);
});
