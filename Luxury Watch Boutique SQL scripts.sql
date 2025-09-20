-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema boutique
-- -----------------------------------------------------
DROP SCHEMA IF EXISTS `boutique` ;

-- -----------------------------------------------------
-- Schema boutique
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `boutique` DEFAULT CHARACTER SET utf8mb4 ;
USE `boutique` ;

-- -----------------------------------------------------
-- Table `boutique`.`Customer`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `boutique`.`Customer` (
  `Customer_id` INT NOT NULL AUTO_INCREMENT,
  `Name` VARCHAR(100) NULL,
  `Phone` VARCHAR(20) NULL,
  `Email` VARCHAR(100) NULL,
  `Address` VARCHAR(200) NULL,
  PRIMARY KEY (`Customer_id`),
  UNIQUE INDEX `Email_UNIQUE` (`Email` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `boutique`.`Supplier`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `boutique`.`Supplier` (
  `Supplier_id` INT NOT NULL AUTO_INCREMENT,
  `Name` VARCHAR(50) NULL,
  `Contact_number` VARCHAR(45) NULL,
  `Country` VARCHAR(45) NULL,
  PRIMARY KEY (`Supplier_id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `boutique`.`Watch`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `boutique`.`Watch` (
  `Watch_id` INT NOT NULL AUTO_INCREMENT,
  `Model_name` VARCHAR(50) NULL,
  `Brand` VARCHAR(45) NULL,
  `Price` VARCHAR(45) NULL,
  `Material` VARCHAR(45) NULL,
  `Stock_quantity` VARCHAR(45) NULL,
  `Supplier_Supplier_id` INT NOT NULL,
  PRIMARY KEY (`Watch_id`),
  INDEX `fk_Watch_Supplier1_idx` (`Supplier_Supplier_id` ASC) VISIBLE,
  CONSTRAINT `fk_Watch_Supplier1`
    FOREIGN KEY (`Supplier_Supplier_id`)
    REFERENCES `boutique`.`Supplier` (`Supplier_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `boutique`.`Employee`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `boutique`.`Employee` (
  `Employee_id` INT NOT NULL AUTO_INCREMENT,
  `Name` VARCHAR(100) NULL,
  `Position` VARCHAR(50) NULL,
  `Email` VARCHAR(100) NULL,
  `Phone` VARCHAR(20) NULL,
  PRIMARY KEY (`Employee_id`),
  UNIQUE INDEX `Email_UNIQUE` (`Email` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `boutique`.`Sale`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `boutique`.`Sale` (
  `Sale_id` INT NOT NULL AUTO_INCREMENT,
  `Date` DATE NULL,
  `Total_amount` DECIMAL(10,2) NULL,
  `Payment_method` VARCHAR(50) NULL,
  `Customer_Customer_id` INT NOT NULL,
  `Employee_Employee_id` INT NOT NULL,
  PRIMARY KEY (`Sale_id`),
  INDEX `fk_Sale_Customer_idx` (`Customer_Customer_id` ASC) VISIBLE,
  INDEX `fk_Sale_Employee1_idx` (`Employee_Employee_id` ASC) VISIBLE,
  CONSTRAINT `fk_Sale_Customer`
    FOREIGN KEY (`Customer_Customer_id`)
    REFERENCES `boutique`.`Customer` (`Customer_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Sale_Employee1`
    FOREIGN KEY (`Employee_Employee_id`)
    REFERENCES `boutique`.`Employee` (`Employee_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `boutique`.`Watch_has_Sale`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `boutique`.`Watch_has_Sale` (
  `Watch_Watch_id` INT NOT NULL,
  `Sale_Sale_id` INT NOT NULL,
  PRIMARY KEY (`Watch_Watch_id`, `Sale_Sale_id`),
  INDEX `fk_Watch_has_Sale_Sale1_idx` (`Sale_Sale_id` ASC) VISIBLE,
  INDEX `fk_Watch_has_Sale_Watch1_idx` (`Watch_Watch_id` ASC) VISIBLE,
  CONSTRAINT `fk_Watch_has_Sale_Watch1`
    FOREIGN KEY (`Watch_Watch_id`)
    REFERENCES `boutique`.`Watch` (`Watch_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Watch_has_Sale_Sale1`
    FOREIGN KEY (`Sale_Sale_id`)
    REFERENCES `boutique`.`Sale` (`Sale_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
