{** bm_product_labels/templates/views/bm_labels/update.tpl **}
{capture name="mainbox_title"}
    {if $label_id}{__("bm_labels.edit_label")}{else}{__("bm_labels.add_label")}{/if}
{/capture}

{capture name="buttons"}
    <a class="btn btn-default" href="{"bm_labels.manage"|fn_url}">&larr; {__("bm_labels.manage_labels")}</a>
    <button type="submit" form="bm_label_form" class="btn btn-primary">{__("save")}</button>
{/capture}

{capture name="content"}
<form action="{"bm_labels.update"|fn_url}" method="post" name="bm_label_form" id="bm_label_form" enctype="multipart/form-data">
    {if $label_id}
        <input type="hidden" name="label_id" value="{$label_id}" />
    {/if}

    <div class="row-fluid">
        <div class="span8">

            {** Name **}
            <div class="control-group">
                <label class="control-label cm-required" for="label_name">{__("name")}</label>
                <div class="controls">
                    <input type="text" id="label_name" name="label[name]" value="{$label.name|default:''|escape}" class="input-xxlarge" required />
                </div>
            </div>

            {** Description **}
            <div class="control-group">
                <label class="control-label" for="label_description">{__("description")}</label>
                <div class="controls">
                    <textarea id="label_description" name="label[description]" class="input-xxlarge" rows="4">{$label.description|default:''|escape}</textarea>
                </div>
            </div>

            {** Dimensions **}
            <div class="control-group">
                <label class="control-label">{__("bm_labels.length")} / {__("bm_labels.width")}</label>
                <div class="controls form-inline">
                    <input type="number" step="0.01" name="label[length]" value="{$label.length|default:0}" class="input-small" placeholder="{__("bm_labels.length")}" />
                    &nbsp;×&nbsp;
                    <input type="number" step="0.01" name="label[width]" value="{$label.width|default:0}" class="input-small" placeholder="{__("bm_labels.width")}" />
                    <span class="help-inline">mm</span>
                </div>
            </div>

            {** Material **}
            <div class="control-group">
                <label class="control-label" for="label_material">{__("bm_labels.material")}</label>
                <div class="controls">
                    <select id="label_material" name="label[material]" class="input-large">
                        <option value="">&mdash; {__("select")} &mdash;</option>
                        {foreach from=$materials key="key" item="title"}
                            <option value="{$key}" {if $label.material === $key}selected="selected"{/if}>{$title|escape}</option>
                        {/foreach}
                    </select>
                </div>
            </div>

            {** Shape **}
            <div class="control-group">
                <label class="control-label" for="label_shape">{__("bm_labels.shape")}</label>
                <div class="controls">
                    <select id="label_shape" name="label[shape]" class="input-large">
                        <option value="">&mdash; {__("select")} &mdash;</option>
                        {foreach from=$shapes key="key" item="title"}
                            <option value="{$key}" {if $label.shape === $key}selected="selected"{/if}>{$title|escape}</option>
                        {/foreach}
                    </select>
                </div>
            </div>

            {** Status **}
            <div class="control-group">
                <label class="control-label" for="label_status">{__("status")}</label>
                <div class="controls">
                    <select id="label_status" name="label[status]" class="input-medium">
                        <option value="A" {if $label.status === 'A' || !$label.status}selected="selected"{/if}>{__("active")}</option>
                        <option value="D" {if $label.status === 'D'}selected="selected"{/if}>{__("disabled")}</option>
                    </select>
                </div>
            </div>

        </div>{** /span8 **}

        <div class="span4">
            {** Image **}
            <div class="control-group">
                <label class="control-label">{__("image")}</label>
                <div class="controls">
                    {if !empty($label.image_pair)}
                        <div class="bm-current-image" style="margin-bottom:8px;">
                            <img src="{$label.image_pair.icon.image_path}" alt="{$label.name}" style="max-width:160px;max-height:160px;border:1px solid #ddd;padding:4px;" />
                        </div>
                    {/if}
                    <input type="file" name="bm_label_main_image[image][0]" accept="image/*" />
                    <p class="help-block">{__("bm_labels.image_hint")}</p>
                </div>
            </div>
        </div>
    </div>

    <div class="row-fluid">
        <button type="submit" class="btn btn-primary">{__("save")}</button>
        <a class="btn btn-default" href="{"bm_labels.manage"|fn_url}">{__("cancel")}</a>
    </div>

</form>
{/capture}

{include file="common/mainbox.tpl" title=$smarty.capture.mainbox_title content=$smarty.capture.content buttons=$smarty.capture.buttons}
