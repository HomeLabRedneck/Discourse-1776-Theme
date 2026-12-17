import TavernSign from "./tavern-sign.gjs";

// The hanging sign, placed at the end of Discourse's built-in welcome banner.
const TavernBannerSign = <template>
  {{#if settings.show_hanging_sign}}
    <div class="tavern-banner-sign">
      <TavernSign />
    </div>
  {{/if}}
</template>;

export default TavernBannerSign;
