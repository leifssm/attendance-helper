/// <reference path="../pb_data/types.d.ts" />
migrate((app) => {
  const collection = app.findCollectionByNameOrId("pbc_1822076064")

  // update field
  collection.fields.addAt(1, new Field({
    "hidden": false,
    "id": "number373152277",
    "max": null,
    "min": null,
    "name": "attendanceId",
    "onlyInt": true,
    "presentable": false,
    "required": false,
    "system": false,
    "type": "number"
  }))

  return app.save(collection)
}, (app) => {
  const collection = app.findCollectionByNameOrId("pbc_1822076064")

  // update field
  collection.fields.addAt(1, new Field({
    "hidden": false,
    "id": "number373152277",
    "max": 12,
    "min": 12,
    "name": "attendanceId",
    "onlyInt": true,
    "presentable": false,
    "required": false,
    "system": false,
    "type": "number"
  }))

  return app.save(collection)
})
