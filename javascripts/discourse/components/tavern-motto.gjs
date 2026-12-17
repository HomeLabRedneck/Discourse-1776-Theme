import { i18n } from "discourse-i18n";

// One line under the headline of Discourse's built-in welcome banner.
const TavernMotto = <template>
  {{#if settings.show_welcome_banner}}
    <p class="tavern-motto">
      <span class="tavern-motto__kicker">
        <span aria-hidden="true">☞ </span>{{i18n (themePrefix "banner.kicker")}}
      </span>
      <em class="tavern-motto__text">
        {{i18n (themePrefix "banner.title_line_1")}}
        {{i18n (themePrefix "banner.title_line_2")}}
      </em>
    </p>
  {{/if}}
</template>;

export default TavernMotto;
