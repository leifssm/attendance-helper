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

  // update field
  collection.fields.addAt(2, new Field({
    "hidden": false,
    "id": "date2032883439",
    "max": "",
    "min": "2025-09-01 12:00:00.000Z",
    "name": "forDate",
    "presentable": false,
    "required": true,
    "system": false,
    "type": "date"
  }))

  return app.save(collection)
}, (app) => {
  const collection = app.findCollectionByNameOrId("pbc_1822076064")

  // update field
  collection.fields.addAt(1, new Field({
    "hidden": false,
    "id": "number373152277",
    "max": null,
    "min": null,
    "name": "attendance_id",
    "onlyInt": true,
    "presentable": false,
    "required": false,
    "system": false,
    "type": "number"
  }))

  // update field
  collection.fields.addAt(2, new Field({
    "hidden": false,
    "id": "date2032883439",
    "max": "",
    "min": "2025-09-01 12:00:00.000Z",
    "name": "for_date",
    "presentable": false,
    "required": true,
    "system": false,
    "type": "date"
  }))

  return app.save(collection)
})
