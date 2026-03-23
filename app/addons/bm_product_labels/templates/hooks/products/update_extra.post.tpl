{** Hook: products/detailed_content.tpl (or add_to_cart_extra.tpl depending on theme) **}
{** Injected via hook: products:update_extra **}
{** File: templates/hooks/products/update_extra.post.tpl **}

<div class="control-group bm-allow-labels-toggle">
    <label class="control-label" for="bm_allow_labels">
        {__("bm_labels.allow_labels")}
    </label>
    <div class="controls">
        <input type="checkbox"
               id="bm_allow_labels"
               name="product_data[bm_allow_labels]"
               value="Y"
               {if $product_data.bm_allow_labels === 'Y'}checked="checked"{/if} />
        <span class="help-inline">{__("bm_labels.allow_labels_hint")}</span>
    </div>
</div>
