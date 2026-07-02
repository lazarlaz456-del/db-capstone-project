-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema little_lemon_db
-- -----------------------------------------------------
DROP SCHEMA IF EXISTS `little_lemon_db` ;

-- -----------------------------------------------------
-- Schema little_lemon_db
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `little_lemon_db` DEFAULT CHARACTER SET utf8 ;
USE `little_lemon_db` ;

-- -----------------------------------------------------
-- Table `little_lemon_db`.`Customer`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `little_lemon_db`.`Customer` ;

CREATE TABLE IF NOT EXISTS `little_lemon_db`.`Customer` (
  `customer_id` INT NOT NULL,
  `first_name` VARCHAR(55) NOT NULL,
  `last_name` VARCHAR(55) NOT NULL,
  `phone_number` VARCHAR(20) NOT NULL,
  `email` VARCHAR(55) NULL,
  PRIMARY KEY (`customer_id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `little_lemon_db`.`Staff`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `little_lemon_db`.`Staff` ;

CREATE TABLE IF NOT EXISTS `little_lemon_db`.`Staff` (
  `staff_id` INT NOT NULL,
  `staff_first_name` VARCHAR(55) NOT NULL,
  `staff_last_name` VARCHAR(55) NOT NULL,
  `role` VARCHAR(45) NOT NULL,
  `salary` DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (`staff_id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `little_lemon_db`.`Menu_item`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `little_lemon_db`.`Menu_item` ;

CREATE TABLE IF NOT EXISTS `little_lemon_db`.`Menu_item` (
  `menu_item_id` INT NOT NULL,
  `item_name` VARCHAR(55) NOT NULL,
  `category` VARCHAR(55) NOT NULL,
  `price` DECIMAL(8,2) NOT NULL,
  PRIMARY KEY (`menu_item_id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `little_lemon_db`.`Bookings`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `little_lemon_db`.`Bookings` ;

CREATE TABLE IF NOT EXISTS `little_lemon_db`.`Bookings` (
  `booking_id` INT NOT NULL,
  `customer_id` INT NOT NULL,
  `booking_date` DATE NOT NULL,
  `table_number` INT NOT NULL,
  PRIMARY KEY (`booking_id`),
  INDEX `fk_bookings_customer_id_idx` (`customer_id` ASC) VISIBLE,
  CONSTRAINT `fk_bookings_customer_id`
    FOREIGN KEY (`customer_id`)
    REFERENCES `little_lemon_db`.`Customer` (`customer_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `little_lemon_db`.`Orders`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `little_lemon_db`.`Orders` ;

CREATE TABLE IF NOT EXISTS `little_lemon_db`.`Orders` (
  `order_id` INT NOT NULL,
  `customer_id` INT NOT NULL,
  `staff_id` INT NOT NULL,
  `order_date` DATE NOT NULL,
  `total_cost` DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (`order_id`),
  INDEX `fk_orders_customer_id_idx` (`customer_id` ASC) VISIBLE,
  INDEX `fk_orders_staff_id_idx` (`staff_id` ASC) VISIBLE,
  CONSTRAINT `fk_orders_customer_id`
    FOREIGN KEY (`customer_id`)
    REFERENCES `little_lemon_db`.`Customer` (`customer_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_orders_staff_id`
    FOREIGN KEY (`staff_id`)
    REFERENCES `little_lemon_db`.`Staff` (`staff_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `little_lemon_db`.`Order_items`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `little_lemon_db`.`Order_items` ;

CREATE TABLE IF NOT EXISTS `little_lemon_db`.`Order_items` (
  `order_item_id` INT NOT NULL,
  `order_id` INT NOT NULL,
  `menu_item_id` INT NOT NULL,
  `quantity` INT NOT NULL,
  `item_price` DECIMAL(8,2) NOT NULL,
  PRIMARY KEY (`order_item_id`),
  INDEX `fk_order_item_orders_id_idx` (`order_id` ASC) VISIBLE,
  INDEX `fk_order_item_menu_item_id_idx` (`menu_item_id` ASC) VISIBLE,
  CONSTRAINT `fk_order_item_orders_id`
    FOREIGN KEY (`order_id`)
    REFERENCES `little_lemon_db`.`Orders` (`order_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_order_item_menu_item_id`
    FOREIGN KEY (`menu_item_id`)
    REFERENCES `little_lemon_db`.`Menu_item` (`menu_item_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `little_lemon_db`.`Order_delivery_status`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `little_lemon_db`.`Order_delivery_status` ;

CREATE TABLE IF NOT EXISTS `little_lemon_db`.`Order_delivery_status` (
  `delivery_id` INT NOT NULL,
  `order_id` INT NOT NULL,
  `delivery_date` DATE NOT NULL,
  `status` VARCHAR(55) NOT NULL,
  PRIMARY KEY (`delivery_id`),
  INDEX `fk_order_delivery_status_orders_id_idx` (`order_id` ASC) VISIBLE,
  CONSTRAINT `fk_order_delivery_status_orders_id`
    FOREIGN KEY (`order_id`)
    REFERENCES `little_lemon_db`.`Orders` (`order_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
