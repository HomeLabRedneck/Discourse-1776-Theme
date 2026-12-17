import { i18n } from "discourse-i18n";
import { starRing } from "../lib/tavern-stars.js";

const STARS = starRing(20, 20, 12.5, 2.9);

// Replaces the header logo: the star-ring mark, the site title in gilt, and a
// tagline. When the header is showing a topic title, only the mark remains.
const TavernLogo = <template>
  <span class="tavern-logo">
    <svg aria-hidden="true" class="tavern-logo__mark" viewBox="0 0 40 40">
      <circle cx="20" cy="20" r="19" />
      {{#each STARS as |points|}}
        <polygon points={{points}} />
      {{/each}}
    </svg>
    {{#if @outletArgs.minimized}}
      <span class="sr-only">{{@outletArgs.title}}</span>
    {{else}}
      <span class="tavern-logo__text">
        <span class="tavern-logo__name">{{@outletArgs.title}}</span>
        <span class="tavern-logo__tagline">
          {{i18n (themePrefix "header.tagline")}}
        </span>
      </span>
    {{/if}}
  </span>
</template>;

export default TavernLogo;
