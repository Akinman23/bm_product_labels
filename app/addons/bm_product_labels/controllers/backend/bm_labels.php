<?php
/**
 * bm_product_labels — Backend controller
 * Handles admin CRUD for labels (Бирки).
 *
 * URL: admin.php?dispatch=bm_labels[.{action}]
 */

if (!defined('BOOTSTRAP')) { die('Access denied'); }

if ($mode === 'manage') {
    // ── List all labels ──────────────────────────────────────────────────────
    $params = $_REQUEST;

    [$labels, $search] = fn_bm_get_labels(
        $params,
        Registry::get('settings.Appearance.admin_elements_per_page'),
        DESCR_SL
    );

    Tygh::$app['view']->assign('labels', $labels);
    Tygh::$app['view']->assign('search', $search);

} elseif ($mode === 'update') {
    // ── Create or edit a label ───────────────────────────────────────────────
    $label_id = isset($_REQUEST['label_id']) ? (int) $_REQUEST['label_id'] : 0;

    if ($label_id) {
        $label = fn_bm_get_label($label_id);
        if (!$label) {
            fn_set_notification('E', __('error'), 'Label not found.');
            return [CONTROLLER_STATUS_REDIRECT, 'bm_labels.manage'];
        }
        Tygh::$app['view']->assign('label', $label);
    }

    Tygh::$app['view']->assign('label_id', $label_id);
    Tygh::$app['view']->assign('materials', BM_LABEL_MATERIALS);
    Tygh::$app['view']->assign('shapes', BM_LABEL_SHAPES);

} elseif ($mode === 'm_delete') {
    // ── Delete multiple labels (from list checkboxes) ────────────────────────
    if (!empty($_REQUEST['label_ids'])) {
        foreach ($_REQUEST['label_ids'] as $label_id) {
            fn_bm_delete_label($label_id);
        }
        fn_set_notification('N', __('notice'), 'Labels deleted.');
    }
    return [CONTROLLER_STATUS_REDIRECT, 'bm_labels.manage'];

} elseif ($mode === 'delete') {
    // ── Delete a single label ────────────────────────────────────────────────
    $label_id = isset($_REQUEST['label_id']) ? (int) $_REQUEST['label_id'] : 0;
    if ($label_id) {
        fn_bm_delete_label($label_id);
        fn_set_notification('N', __('notice'), 'Label deleted.');
    }
    return [CONTROLLER_STATUS_REDIRECT, 'bm_labels.manage'];
}

// ─── POST handlers ────────────────────────────────────────────────────────────
if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    if ($mode === 'update') {
        $label_id = isset($_REQUEST['label_id']) ? (int) $_REQUEST['label_id'] : 0;
        $data     = isset($_REQUEST['label']) ? $_REQUEST['label'] : [];

        $new_label_id = fn_bm_update_label($data, $label_id, DESCR_SL);

        if ($new_label_id) {
            fn_set_notification('N', __('notice'), 'Label saved.');
            return [CONTROLLER_STATUS_REDIRECT, "bm_labels.update?label_id=$new_label_id"];
        }

        return [CONTROLLER_STATUS_REDIRECT, 'bm_labels.manage'];
    }
}
