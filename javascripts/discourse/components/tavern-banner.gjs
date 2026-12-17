import Component from "@glimmer/component";
import { service } from "@ember/service";
import { defaultHomepage } from "discourse/lib/utilities";
import { i18n } from "discourse-i18n";
import TavernSign from "./tavern-sign.gjs";

// The theme's own welcome notice. Used only when Discourse's built-in welcome
// banner is switched off; when it is on, the theme dresses that banner instead
// (see tavern-motto and tavern-banner-sign).
export default class TavernBanner extends Component {
  @service router;
  @service siteSettings;

  get shouldShow() {
    return (
      settings.show_welcome_banner &&
      !this.siteSettings.enable_welcome_banner &&
      this.router.currentRouteName === `discovery.${defaultHomepage()}`
    );
  }

  get showSign() {
    return settings.show_hanging_sign;
  }

  <template>
    {{#if this.shouldShow}}
      <section class="tavern-banner">
        <div class="tavern-banner__text">
          <div class="tavern-banner__kicker">
            <span aria-hidden="true">☞ </span>{{i18n
              (themePrefix "banner.kicker")
            }}
          </div>
          <h1 class="tavern-banner__title">
            {{i18n (themePrefix "banner.title_line_1")}}
            <em>{{i18n (themePrefix "banner.title_line_2")}}</em>
          </h1>
          <p class="tavern-banner__body">
            {{i18n (themePrefix "banner.body")}}
          </p>
        </div>
        {{#if this.showSign}}
          <div class="tavern-banner__sign">
            <TavernSign />
          </div>
        {{/if}}
      </section>
    {{/if}}
  </template>
}
