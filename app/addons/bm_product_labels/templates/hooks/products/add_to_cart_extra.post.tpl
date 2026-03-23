{** Hook: products/add_to_cart_extra.post.tpl **}
{** Shown on product detail page when bm_allow_labels = Y **}

{if $product.bm_allow_labels === 'Y' && $bm_labels}

<div class="bm-label-selector ty-product-section" id="bm_label_selector_wrap" style="margin: 16px 0;">

    <h4 class="ty-section-title">{__("bm_labels.select_label")}</h4>

    <select id="bm_label_select"
            name="product_data[bm_label_id]"
            class="ty-select-block__select"
            style="width:100%;max-width:400px;">
        <option value="">&mdash; {__("bm_labels.no_label")} &mdash;</option>
        {foreach from=$bm_labels item="label"}
            <option value="{$label.label_id}"
                    data-name="{$label.name|escape}"
                    data-description="{$label.description|escape}"
                    data-image="{$label.image_url|escape}"
                    data-length="{$label.length}"
                    data-width="{$label.width}"
                    data-material="{$label.material|escape}"
                    data-shape="{$label.shape|escape}">
                {$label.name|escape}
            </option>
        {/foreach}
    </select>

    {** Label preview panel — shown/updated via JS **}
    <div id="bm_label_preview" style="display:none; margin-top:16px; padding:12px; border:1px solid #ddd; border-radius:4px; max-width:400px;">
        <div style="display:flex; gap:12px; align-items:flex-start;">
            <div id="bm_label_img_wrap" style="flex-shrink:0;">
                <img id="bm_label_image" src="" alt="" style="max-width:80px;max-height:80px;border:1px solid #eee;" />
            </div>
            <div style="flex:1;">
                <strong id="bm_label_name" style="display:block; margin-bottom:4px;"></strong>
                <p id="bm_label_description" style="color:#666; margin:0 0 8px;"></p>
                <table style="font-size:0.9em; border-collapse:collapse;">
                    <tr>
                        <td style="padding:2px 8px 2px 0; color:#888;">{__("bm_labels.material")}:</td>
                        <td id="bm_label_material"></td>
                    </tr>
                    <tr>
                        <td style="padding:2px 8px 2px 0; color:#888;">{__("bm_labels.shape")}:</td>
                        <td id="bm_label_shape"></td>
                    </tr>
                    <tr>
                        <td style="padding:2px 8px 2px 0; color:#888;">{__("bm_labels.dimensions")}:</td>
                        <td id="bm_label_dimensions"></td>
                    </tr>
                </table>
            </div>
        </div>
    </div>

</div>

<script>
(function() {
    var select  = document.getElementById('bm_label_select');
    var preview = document.getElementById('bm_label_preview');

    if (!select) { return; }

    select.addEventListener('change', function() {
        var opt = select.options[select.selectedIndex];
        if (!opt || !opt.value) {
            preview.style.display = 'none';
            return;
        }

        var imgWrap = document.getElementById('bm_label_img_wrap');
        var img     = document.getElementById('bm_label_image');
        var imageUrl = opt.getAttribute('data-image');

        document.getElementById('bm_label_name').textContent        = opt.getAttribute('data-name') || '';
        document.getElementById('bm_label_description').textContent = opt.getAttribute('data-description') || '';
        document.getElementById('bm_label_material').textContent    = opt.getAttribute('data-material') || '—';
        document.getElementById('bm_label_shape').textContent       = opt.getAttribute('data-shape') || '—';
        document.getElementById('bm_label_dimensions').textContent  =
            opt.getAttribute('data-length') + ' × ' + opt.getAttribute('data-width') + ' mm';

        if (imageUrl) {
            img.src = imageUrl;
            imgWrap.style.display = 'block';
        } else {
            imgWrap.style.display = 'none';
        }

        preview.style.display = 'block';
    });
})();
</script>

{/if}
