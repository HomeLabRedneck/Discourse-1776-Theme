import { i18n } from "discourse-i18n";

// The notice text, rendered inside Discourse's built-in welcome banner in
// place of its "Welcome back…" headline (which the theme hides).
const TavernMotto = <template>
  {{#if settings.show_welcome_banner}}
    <div class="tavern-motto">
      <div class="tavern-motto__kicker">
        <span aria-hidden="true">☞ </span>{{i18n (themePrefix "banner.kicker")}}
      </div>
      <h1 class="tavern-motto__title">
        {{i18n (themePrefix "banner.title_line_1")}}<br />
        <em>{{i18n (themePrefix "banner.title_line_2")}}</em>
      </h1>
      <p class="tavern-motto__body">
        {{i18n (themePrefix "banner.body")}}
      </p>
    </div>
  {{/if}}
</template>;

export default TavernMotto;
