import { i18n } from "discourse-i18n";
import { starRing } from "../lib/tavern-stars.js";

const STARS = starRing(110, 124, 27, 5.4);

const TavernSign = <template>
  <svg
    aria-label={{i18n (themePrefix "sign.label")}}
    class="tavern-sign"
    role="img"
    viewBox="0 0 220 264"
  >
    <g class="tavern-sign__iron" transform="translate(220 0) scale(-1 1)">
      <path d="M8 22 H212" stroke-width="5" />
      <path d="M8 8 V78" stroke-width="5" />
      <path d="M10 70 Q14 26 64 24" stroke-width="3" />
      <path d="M34 24 q-14 2 -14 14 q0 8 8 8 q6 0 6 -6" stroke-width="2.5" />
      <path d="M62 24 V58 M158 24 V58" stroke-width="2.5" />
      <circle cx="62" cy="60" r="4" stroke-width="2" />
      <circle cx="158" cy="60" r="4" stroke-width="2" />
    </g>
    <path
      class="tavern-sign__board"
      d="M26 112 Q26 64 110 64 Q194 64 194 112 V250 H26 Z"
    />
    <path
      class="tavern-sign__inset"
      d="M34 114 Q34 72 110 72 Q186 72 186 114 V242 H34 Z"
    />
    {{#each STARS as |points|}}
      <polygon class="tavern-sign__star" points={{points}} />
    {{/each}}
    <text class="tavern-sign__name" text-anchor="middle" x="110" y="184">
      {{i18n (themePrefix "sign.line_1")}}
    </text>
    <text class="tavern-sign__name" text-anchor="middle" x="110" y="210">
      {{i18n (themePrefix "sign.line_2")}}
    </text>
    <text class="tavern-sign__tagline" text-anchor="middle" x="110" y="231">
      {{i18n (themePrefix "sign.tagline")}}
    </text>
  </svg>
</template>;

export default TavernSign;
