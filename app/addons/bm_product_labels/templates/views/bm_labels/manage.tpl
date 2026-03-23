{** bm_product_labels/templates/views/bm_labels/manage.tpl **}
{capture name="mainbox_title"}{__("bm_labels.manage_labels")}{/capture}

{capture name="buttons"}
    <a class="btn btn-primary" href="{"bm_labels.update"|fn_url}">{__("bm_labels.add_label")}</a>
{/capture}

{capture name="content"}
<form action="{""|fn_url}" method="post" name="manage_labels_form" id="manage_labels_form">
    <input type="hidden" name="dispatch" value="bm_labels.m_delete" />

    {if $labels}
    <table class="table table-striped">
        <thead>
            <tr>
                <th><input type="checkbox" id="check_all_bm_labels" onclick="Tygh.selectTableItems('manage_labels_form', this.checked);" /></th>
                <th>{__("image")}</th>
                <th>{__("name")}</th>
                <th>{__("bm_labels.material")}</th>
                <th>{__("bm_labels.shape")}</th>
                <th>{__("bm_labels.dimensions")}</th>
                <th>{__("status")}</th>
                <th></th>
            </tr>
        </thead>
        <tbody>
        {foreach from=$labels item="label"}
            <tr>
                <td><input type="checkbox" name="label_ids[]" value="{$label.label_id}" /></td>
                <td>
                    {if $label.image_pair}
                        <img src="{$label.image_pair.icon.image_path}" alt="{$label.name}" style="max-width:50px;max-height:50px;" />
                    {else}
                        &mdash;
                    {/if}
                </td>
                <td>
                    <a href="{"bm_labels.update?label_id=`$label.label_id`"|fn_url}">{$label.name|escape}</a>
                </td>
                <td>{$label.material|escape}</td>
                <td>{$label.shape|escape}</td>
                <td>{$label.length} × {$label.width}</td>
                <td>
                    <span class="label label-{if $label.status === 'A'}success{else}default{/if}">
                        {if $label.status === 'A'}{__("active")}{else}{__("disabled")}{/if}
                    </span>
                </td>
                <td>
                    <a class="btn btn-xs btn-default" href="{"bm_labels.update?label_id=`$label.label_id`"|fn_url}">{__("edit")}</a>
                    <a class="btn btn-xs btn-danger cm-confirm" href="{"bm_labels.delete?label_id=`$label.label_id`"|fn_url}">{__("delete")}</a>
                </td>
            </tr>
        {/foreach}
        </tbody>
    </table>

    {include file="common/pagination.tpl" id="pagination_label_top" search=$search}

    <div class="row-fluid">
        <button type="submit" class="btn btn-danger">{__("delete_selected")}</button>
    </div>

    {else}
        <p class="no-items">{__("no_data")}</p>
    {/if}
</form>
{/capture}

{include file="common/mainbox.tpl" title=$smarty.capture.mainbox_title content=$smarty.capture.content buttons=$smarty.capture.buttons}
