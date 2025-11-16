USE insectdb;

START TRANSACTION;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS sightings, locations, insects;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE insects (
  id             INT UNSIGNED NOT NULL AUTO_INCREMENT,
  commonName     VARCHAR(100) NOT NULL,
  scientificName VARCHAR(100) NOT NULL,
  insectOrder    VARCHAR(50)  NOT NULL,
  family         VARCHAR(50)  NULL DEFAULT 'N/A',
  description    TEXT NULL,
  invasive       TINYINT(1)   NOT NULL DEFAULT 0,
  created_at     TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY scientificName_UNIQUE (scientificName)
);

CREATE TABLE locations (
  id         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  country    VARCHAR(50)  NOT NULL DEFAULT 'USA',
  stateProv  VARCHAR(50)  NOT NULL,
  county     VARCHAR(50)  NULL,
  locality   VARCHAR(100) NULL,
  latitude   VARCHAR(20)  NULL,
  longitude  VARCHAR(20)  NULL,
  created_at TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id)
);

CREATE TABLE sightings (
  id           INT UNSIGNED NOT NULL AUTO_INCREMENT,
  insect_id    INT UNSIGNED NOT NULL,
  location_id  INT UNSIGNED NOT NULL,
  observer     VARCHAR(50)  NULL DEFAULT 'N/A',
  notes        TEXT NULL,
  observed_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  verified     TINYINT(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (id),
  FOREIGN KEY (insect_id)   REFERENCES insectdb.insects(id),
  FOREIGN KEY (location_id) REFERENCES insectdb.locations(id)
);

INSERT INTO insects (commonName, scientificName, insectOrder, family, description, invasive) VALUES
  ('Spotted Lanternfly','Lycorma delicatula','Hemiptera','Fulgoridae','Invasive plant hopper',1),
  ('Monarch Butterfly','Danaus plexippus','Lepidoptera','Nymphalidae','Migratory butterfly',0),
  ('Western Honey Bee','Apis mellifera','Hymenoptera','Apidae','Managed pollinator',0);

INSERT INTO locations (country, stateProv, county, locality, latitude, longitude) VALUES
  ('USA','New Jersey','Camden','Backyard maple','39.94','-75.07'),
  ('USA','Illinois','Jackson','Trail','37.72','-89.22'),
  ('USA','California','Alameda','City park','37.77','-122.24');

INSERT INTO sightings (insect_id, location_id, observer, notes, verified) VALUES
  ((SELECT id FROM insects WHERE scientificName='Lycorma delicatula'),
   (SELECT id FROM locations WHERE stateProv='New Jersey' AND county='Camden'),
   'ajoseph','tree-of-heaven',1),
  ((SELECT id FROM insects WHERE scientificName='Danaus plexippus'),
   (SELECT id FROM locations WHERE stateProv='Illinois' AND county='Jackson'),
   'ranger','on milkweed',1),
  ((SELECT id FROM insects WHERE scientificName='Apis mellifera'),
   (SELECT id FROM locations WHERE stateProv='California' AND county='Alameda'),
   'sam','near clover',0);
 COMMIT;