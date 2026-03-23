{** Hook: orders/products_info.post.tpl **}
{** Shows selected label info in order details (admin + user) **}

{if !empty($product.bm_label)}
    {assign var="bm_label" value=$product.bm_label}
    <div class="bm-order-label-info" style="margin-top:6px; padding:6px 10px; background:#f9f9f9; border-left:3px solid #ccc; font-size:0.9em;">
        <strong>{__("bm_labels.selected_label")}:</strong> {$bm_label.label_name|escape}
        {if !empty($bm_label.label_data)}
            {assign var="ld" value=$bm_label.label_data}
            &mdash; {__("bm_labels.material")}: {$ld.material|escape},
            {__("bm_labels.shape")}: {$ld.shape|escape},
            {__("bm_labels.dimensions")}: {$ld.length} × {$ld.width} mm
        {/if}
    </div>
{/if}
