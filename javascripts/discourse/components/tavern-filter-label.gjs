import { i18n } from "discourse-i18n";

// Labels the category and tag dropdowns as filters, so the "Categories"
// dropdown is not mistaken for the "Categories" tab beside it.
const TavernFilterLabel = <template>
  <li class="tavern-filter-label">
    {{i18n (themePrefix "navigation.filter_by")}}
  </li>
</template>;

export default TavernFilterLabel;
