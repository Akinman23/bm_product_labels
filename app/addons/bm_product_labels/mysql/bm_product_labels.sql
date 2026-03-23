-- bm_product_labels install SQL

CREATE TABLE IF NOT EXISTS `?:bm_labels` (
    `label_id`    INT(11)      NOT NULL AUTO_INCREMENT,
    `name`        VARCHAR(255) NOT NULL DEFAULT '',
    `description` TEXT,
    `image_id`    INT(11)      NOT NULL DEFAULT 0,
    `length`      DECIMAL(10,2) NOT NULL DEFAULT 0,
    `width`       DECIMAL(10,2) NOT NULL DEFAULT 0,
    `material`    VARCHAR(64)  NOT NULL DEFAULT '',
    `shape`       VARCHAR(64)  NOT NULL DEFAULT '',
    `status`      CHAR(1)      NOT NULL DEFAULT 'A',
    `created`     INT(11)      NOT NULL DEFAULT 0,
    `updated`     INT(11)      NOT NULL DEFAULT 0,
    PRIMARY KEY (`label_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `?:bm_product_label_settings` (
    `product_id`     INT(11) NOT NULL,
    `allow_labels`   TINYINT(1) NOT NULL DEFAULT 0,
    PRIMARY KEY (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `?:bm_order_labels` (
    `id`          INT(11)      NOT NULL AUTO_INCREMENT,
    `order_id`    INT(11)      NOT NULL,
    `product_id`  INT(11)      NOT NULL,
    `cart_id`     VARCHAR(64)  NOT NULL DEFAULT '',
    `label_id`    INT(11)      NOT NULL,
    `label_name`  VARCHAR(255) NOT NULL DEFAULT '',
    `label_data`  TEXT,
    PRIMARY KEY (`id`),
    KEY `order_id` (`order_id`),
    KEY `product_id` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
