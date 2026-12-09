{
	"patcher": {
		"fileversion": 1,
		"appversion": {
			"major": 9,
			"minor": 1,
			"revision": 5,
			"architecture": "x64",
			"modernui": 1
		},
		"classnamespace": "box",
		"rect": [
			100.0,
			100.0,
			1000.0,
			600.0
		],
		"openrect": [
			0.0,
			0.0,
			0.0,
			169.0
		],
		"bglocked": 0,
		"openinpresentation": 1,
		"default_fontsize": 10.0,
		"default_fontface": 0,
		"default_fontname": "Arial Bold",
		"gridonopen": 1,
		"gridsize": [
			8.0,
			8.0
		],
		"gridsnaponopen": 1,
		"objectsnaponopen": 1,
		"statusbarvisible": 2,
		"toolbarvisible": 1,
		"boxanimatetime": 500,
		"enablehscroll": 1,
		"enablevscroll": 1,
		"devicewidth": 392.0,
		"description": "RipCord - tape stop",
		"digest": "",
		"tags": "",
		"style": "",
		"subpatcher_template": "",
		"boxes": [
			{
				"box": {
					"id": "bg",
					"maxclass": "panel",
					"patching_rect": [
						700.0,
						20.0,
						60.0,
						30.0
					],
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						0.0,
						0.0,
						392.0,
						169.0
					],
					"bgcolor": [
						0.13,
						0.12,
						0.11,
						1.0
					],
					"mode": 0,
					"rounded": 0,
					"background": 1,
					"ignoreclick": 1
				}
			},
			{
				"box": {
					"id": "stripe",
					"maxclass": "panel",
					"patching_rect": [
						700.0,
						60.0,
						60.0,
						10.0
					],
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						0.0,
						0.0,
						392.0,
						4.0
					],
					"bgcolor": [
						1.0,
						0.45,
						0.12,
						1.0
					],
					"mode": 0,
					"rounded": 0,
					"background": 1,
					"ignoreclick": 1
				}
			},
			{
				"box": {
					"id": "title",
					"maxclass": "comment",
					"patching_rect": [
						700.0,
						80.0,
						100.0,
						30.0
					],
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						10.0,
						10.0,
						130.0,
						30.0
					],
					"text": "RipCord",
					"fontname": "Arial Black",
					"fontsize": 20.0,
					"textcolor": [
						0.95,
						0.91,
						0.82,
						1.0
					],
					"ignoreclick": 1
				}
			},
			{
				"box": {
					"id": "sub",
					"maxclass": "comment",
					"patching_rect": [
						700.0,
						115.0,
						140.0,
						18.0
					],
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						12.0,
						38.0,
						130.0,
						18.0
					],
					"text": "TAPE STOP",
					"fontname": "Arial Bold",
					"fontsize": 9.0,
					"textcolor": [
						1.0,
						0.45,
						0.12,
						1.0
					],
					"ignoreclick": 1
				}
			},
			{
				"box": {
					"id": "pull",
					"maxclass": "live.text",
					"patching_rect": [
						20.0,
						20.0,
						80.0,
						40.0
					],
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"presentation": 1,
					"presentation_rect": [
						150.0,
						12.0,
						140.0,
						44.0
					],
					"mode": 1,
					"text": "PULL",
					"texton": "STOPPING",
					"varname": "Pull",
					"parameter_enable": 1,
					"ignoreclick": 1,
					"fontname": "Arial Black",
					"fontsize": 13.0,
					"bgcolor": [
						0.22,
						0.2,
						0.18,
						1.0
					],
					"bgoncolor": [
						1.0,
						0.45,
						0.12,
						1.0
					],
					"activebgcolor": [
						0.22,
						0.2,
						0.18,
						1.0
					],
					"activebgoncolor": [
						1.0,
						0.45,
						0.12,
						1.0
					],
					"textcolor": [
						0.95,
						0.91,
						0.82,
						1.0
					],
					"textoncolor": [
						0.13,
						0.12,
						0.11,
						1.0
					],
					"bordercolor": [
						0.45,
						0.42,
						0.38,
						1.0
					],
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Pull",
							"parameter_shortname": "Pull",
							"parameter_type": 2,
							"parameter_mmin": 0.0,
							"parameter_mmax": 1.0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 0,
							"parameter_enum": [
								"off",
								"on"
							]
						}
					}
				}
			},
			{
				"box": {
					"id": "pullclick",
					"maxclass": "ubutton",
					"patching_rect": [
						20.0,
						140.0,
						80.0,
						40.0
					],
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"bang",
						"bang",
						"",
						"int"
					],
					"presentation": 1,
					"presentation_rect": [
						150.0,
						12.0,
						140.0,
						44.0
					],
					"hilite": 0
				}
			},
			{
				"box": {
					"id": "hold",
					"maxclass": "live.text",
					"patching_rect": [
						120.0,
						140.0,
						60.0,
						18.0
					],
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"presentation": 1,
					"presentation_rect": [
						302.0,
						12.0,
						80.0,
						19.0
					],
					"text": "HOLD",
					"texton": "HOLD",
					"varname": "Hold Mode",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Hold Mode",
							"parameter_shortname": "Hold",
							"parameter_type": 2,
							"parameter_mmin": 0.0,
							"parameter_mmax": 1.0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 0,
							"parameter_enum": [
								"off",
								"on"
							]
						}
					},
					"mode": 1,
					"parameter_enable": 1,
					"fontname": "Arial Bold",
					"fontsize": 9.0,
					"bgcolor": [
						0.22,
						0.2,
						0.18,
						1.0
					],
					"bgoncolor": [
						1.0,
						0.45,
						0.12,
						1.0
					],
					"activebgcolor": [
						0.22,
						0.2,
						0.18,
						1.0
					],
					"activebgoncolor": [
						1.0,
						0.45,
						0.12,
						1.0
					],
					"textcolor": [
						0.45,
						0.42,
						0.38,
						1.0
					],
					"textoncolor": [
						0.13,
						0.12,
						0.11,
						1.0
					],
					"bordercolor": [
						0.45,
						0.42,
						0.38,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "spin",
					"maxclass": "live.text",
					"patching_rect": [
						200.0,
						140.0,
						60.0,
						18.0
					],
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"presentation": 1,
					"presentation_rect": [
						302.0,
						37.0,
						80.0,
						19.0
					],
					"text": "SPIN UP",
					"texton": "SPIN UP",
					"varname": "Spin Up",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Spin Up",
							"parameter_shortname": "Spin Up",
							"parameter_type": 2,
							"parameter_mmin": 0.0,
							"parameter_mmax": 1.0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 0,
							"parameter_enum": [
								"off",
								"on"
							]
						}
					},
					"mode": 1,
					"parameter_enable": 1,
					"fontname": "Arial Bold",
					"fontsize": 9.0,
					"bgcolor": [
						0.22,
						0.2,
						0.18,
						1.0
					],
					"bgoncolor": [
						1.0,
						0.45,
						0.12,
						1.0
					],
					"activebgcolor": [
						0.22,
						0.2,
						0.18,
						1.0
					],
					"activebgoncolor": [
						1.0,
						0.45,
						0.12,
						1.0
					],
					"textcolor": [
						0.45,
						0.42,
						0.38,
						1.0
					],
					"textoncolor": [
						0.13,
						0.12,
						0.11,
						1.0
					],
					"bordercolor": [
						0.45,
						0.42,
						0.38,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "rate",
					"maxclass": "live.dial",
					"patching_rect": [
						300.0,
						20.0,
						44.0,
						48.0
					],
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"presentation": 1,
					"presentation_rect": [
						14.0,
						80.0,
						60.0,
						72.0
					],
					"varname": "Stop Rate",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Stop Rate",
							"parameter_shortname": "Stop",
							"parameter_type": 2,
							"parameter_mmin": 0.0,
							"parameter_mmax": 6.0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							],
							"parameter_unitstyle": 0,
							"parameter_enum": [
								"2 Bar",
								"1 Bar",
								"1/2",
								"1/4",
								"1/8",
								"1/16",
								"1/32"
							]
						}
					},
					"parameter_enable": 1,
					"showname": 1,
					"shownumber": 1,
					"activedialcolor": [
						1.0,
						0.45,
						0.12,
						1.0
					],
					"activeneedlecolor": [
						0.95,
						0.91,
						0.82,
						1.0
					],
					"textcolor": [
						0.95,
						0.91,
						0.82,
						1.0
					],
					"fontname": "Arial Bold",
					"fontsize": 10.0
				}
			},
			{
				"box": {
					"id": "curve",
					"maxclass": "live.dial",
					"patching_rect": [
						380.0,
						20.0,
						44.0,
						48.0
					],
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"presentation": 1,
					"presentation_rect": [
						90.0,
						80.0,
						60.0,
						72.0
					],
					"varname": "Curve",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Curve",
							"parameter_shortname": "Curve",
							"parameter_type": 1,
							"parameter_mmin": -100.0,
							"parameter_mmax": 100.0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 0
						}
					},
					"parameter_enable": 1,
					"showname": 1,
					"shownumber": 1,
					"activedialcolor": [
						1.0,
						0.45,
						0.12,
						1.0
					],
					"activeneedlecolor": [
						0.95,
						0.91,
						0.82,
						1.0
					],
					"textcolor": [
						0.95,
						0.91,
						0.82,
						1.0
					],
					"fontname": "Arial Bold",
					"fontsize": 10.0
				}
			},
			{
				"box": {
					"id": "uprate",
					"maxclass": "live.dial",
					"patching_rect": [
						460.0,
						20.0,
						44.0,
						48.0
					],
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"presentation": 1,
					"presentation_rect": [
						166.0,
						80.0,
						60.0,
						72.0
					],
					"varname": "Up Rate",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Up Rate",
							"parameter_shortname": "Up Rate",
							"parameter_type": 2,
							"parameter_mmin": 0.0,
							"parameter_mmax": 6.0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								3
							],
							"parameter_unitstyle": 0,
							"parameter_enum": [
								"2 Bar",
								"1 Bar",
								"1/2",
								"1/4",
								"1/8",
								"1/16",
								"1/32"
							]
						}
					},
					"parameter_enable": 1,
					"showname": 1,
					"shownumber": 1,
					"activedialcolor": [
						1.0,
						0.45,
						0.12,
						1.0
					],
					"activeneedlecolor": [
						0.95,
						0.91,
						0.82,
						1.0
					],
					"textcolor": [
						0.95,
						0.91,
						0.82,
						1.0
					],
					"fontname": "Arial Bold",
					"fontsize": 10.0
				}
			},
			{
				"box": {
					"id": "drive",
					"maxclass": "live.dial",
					"patching_rect": [
						540.0,
						20.0,
						44.0,
						48.0
					],
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"presentation": 1,
					"presentation_rect": [
						242.0,
						80.0,
						60.0,
						72.0
					],
					"varname": "Drive",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Drive",
							"parameter_shortname": "Drive",
							"parameter_type": 0,
							"parameter_mmin": 0.0,
							"parameter_mmax": 100.0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 5
						}
					},
					"parameter_enable": 1,
					"showname": 1,
					"shownumber": 1,
					"activedialcolor": [
						1.0,
						0.45,
						0.12,
						1.0
					],
					"activeneedlecolor": [
						0.95,
						0.91,
						0.82,
						1.0
					],
					"textcolor": [
						0.95,
						0.91,
						0.82,
						1.0
					],
					"fontname": "Arial Bold",
					"fontsize": 10.0
				}
			},
			{
				"box": {
					"id": "wet",
					"maxclass": "live.dial",
					"patching_rect": [
						620.0,
						20.0,
						44.0,
						48.0
					],
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"presentation": 1,
					"presentation_rect": [
						318.0,
						80.0,
						60.0,
						72.0
					],
					"varname": "Dry/Wet",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Dry/Wet",
							"parameter_shortname": "Dry/Wet",
							"parameter_type": 0,
							"parameter_mmin": 0.0,
							"parameter_mmax": 100.0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								100
							],
							"parameter_unitstyle": 5
						}
					},
					"parameter_enable": 1,
					"showname": 1,
					"shownumber": 1,
					"activedialcolor": [
						1.0,
						0.45,
						0.12,
						1.0
					],
					"activeneedlecolor": [
						0.95,
						0.91,
						0.82,
						1.0
					],
					"textcolor": [
						0.95,
						0.91,
						0.82,
						1.0
					],
					"fontname": "Arial Bold",
					"fontsize": 10.0
				}
			},
			{
				"box": {
					"id": "hold+1",
					"maxclass": "newobj",
					"patching_rect": [
						120.0,
						180.0,
						30.0,
						22.0
					],
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"text": "+ 1"
				}
			},
			{
				"box": {
					"id": "downgate",
					"maxclass": "newobj",
					"patching_rect": [
						20.0,
						220.0,
						50.0,
						22.0
					],
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"text": "gate 2 1"
				}
			},
			{
				"box": {
					"id": "upgate",
					"maxclass": "newobj",
					"patching_rect": [
						110.0,
						220.0,
						40.0,
						22.0
					],
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"text": "gate 1"
				}
			},
			{
				"box": {
					"id": "t1",
					"maxclass": "newobj",
					"patching_rect": [
						60.0,
						255.0,
						25.0,
						22.0
					],
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"text": "t 1"
				}
			},
			{
				"box": {
					"id": "t0",
					"maxclass": "newobj",
					"patching_rect": [
						110.0,
						255.0,
						25.0,
						22.0
					],
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"text": "t 0"
				}
			},
			{
				"box": {
					"id": "p-pull",
					"maxclass": "newobj",
					"patching_rect": [
						20.0,
						300.0,
						95.0,
						22.0
					],
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"text": "prepend engage"
				}
			},
			{
				"box": {
					"id": "p-spin",
					"maxclass": "newobj",
					"patching_rect": [
						200.0,
						300.0,
						80.0,
						22.0
					],
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"text": "prepend spin"
				}
			},
			{
				"box": {
					"id": "p-active",
					"maxclass": "newobj",
					"patching_rect": [
						460.0,
						0.0,
						90.0,
						22.0
					],
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"text": "prepend active"
				}
			},
			{
				"box": {
					"id": "p-rate",
					"maxclass": "newobj",
					"patching_rect": [
						300.0,
						100.0,
						80.0,
						22.0
					],
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"text": "prepend rate"
				}
			},
			{
				"box": {
					"id": "s-curve",
					"maxclass": "newobj",
					"patching_rect": [
						380.0,
						80.0,
						45.0,
						22.0
					],
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"text": "/ 100."
				}
			},
			{
				"box": {
					"id": "p-curve",
					"maxclass": "newobj",
					"patching_rect": [
						380.0,
						110.0,
						85.0,
						22.0
					],
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"text": "prepend curve"
				}
			},
			{
				"box": {
					"id": "p-uprate",
					"maxclass": "newobj",
					"patching_rect": [
						460.0,
						100.0,
						90.0,
						22.0
					],
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"text": "prepend uprate"
				}
			},
			{
				"box": {
					"id": "s-drive",
					"maxclass": "newobj",
					"patching_rect": [
						540.0,
						80.0,
						45.0,
						22.0
					],
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"text": "/ 100."
				}
			},
			{
				"box": {
					"id": "p-drive",
					"maxclass": "newobj",
					"patching_rect": [
						540.0,
						110.0,
						85.0,
						22.0
					],
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"text": "prepend drive"
				}
			},
			{
				"box": {
					"id": "s-wet",
					"maxclass": "newobj",
					"patching_rect": [
						620.0,
						80.0,
						45.0,
						22.0
					],
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"text": "/ 100."
				}
			},
			{
				"box": {
					"id": "p-wet",
					"maxclass": "newobj",
					"patching_rect": [
						620.0,
						110.0,
						75.0,
						22.0
					],
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"text": "prepend wet"
				}
			},
			{
				"box": {
					"id": "thisdev",
					"maxclass": "newobj",
					"patching_rect": [
						720.0,
						200.0,
						90.0,
						22.0
					],
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"bang",
						"int",
						"int"
					],
					"text": "live.thisdevice"
				}
			},
			{
				"box": {
					"id": "metro",
					"maxclass": "newobj",
					"patching_rect": [
						720.0,
						240.0,
						115.0,
						22.0
					],
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"text": "metro 200 @active 1"
				}
			},
			{
				"box": {
					"id": "transport",
					"maxclass": "newobj",
					"patching_rect": [
						720.0,
						275.0,
						120.0,
						22.0
					],
					"numinlets": 2,
					"numoutlets": 9,
					"outlettype": [
						"int",
						"int",
						"float",
						"float",
						"float",
						"",
						"int",
						"float",
						""
					],
					"text": "transport"
				}
			},
			{
				"box": {
					"id": "change",
					"maxclass": "newobj",
					"patching_rect": [
						820.0,
						310.0,
						60.0,
						22.0
					],
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"int",
						"int"
					],
					"text": "change 0."
				}
			},
			{
				"box": {
					"id": "p-bpm",
					"maxclass": "newobj",
					"patching_rect": [
						820.0,
						340.0,
						80.0,
						22.0
					],
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"text": "prepend bpm"
				}
			},
			{
				"box": {
					"id": "loadtrig",
					"maxclass": "newobj",
					"patching_rect": [
						720.0,
						380.0,
						130.0,
						22.0
					],
					"numinlets": 1,
					"numoutlets": 6,
					"outlettype": [
						"bang",
						"bang",
						"bang",
						"bang",
						"bang",
						"bang"
					],
					"text": "t b b b b b b"
				}
			},
			{
				"box": {
					"id": "plugin",
					"maxclass": "newobj",
					"patching_rect": [
						20.0,
						360.0,
						55.0,
						22.0
					],
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"text": "plugin~"
				}
			},
			{
				"box": {
					"id": "gen",
					"maxclass": "newobj",
					"text": "gen~",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patching_rect": [
						20.0,
						410.0,
						300.0,
						22.0
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 1,
							"revision": 5,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "dsp.gen",
						"rect": [
							100.0,
							100.0,
							700.0,
							640.0
						],
						"boxes": [
							{
								"box": {
									"id": "g-in1",
									"maxclass": "newobj",
									"text": "in 1",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20.0,
										20.0,
										30.0,
										22.0
									]
								}
							},
							{
								"box": {
									"id": "g-in2",
									"maxclass": "newobj",
									"text": "in 2",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										600.0,
										20.0,
										30.0,
										22.0
									]
								}
							},
							{
								"box": {
									"id": "g-code",
									"maxclass": "codebox",
									"code": "// ============================================================\n//  RipCord - tape stop for audio tracks (gen~ codebox)\n//  Messages into gen~ inlet 1:\n//    engage 0|1   rate 0-6   uprate 0-6   spin 0|1\n//    curve -1..1  bpm <f>    wet 0-1      drive 0-1\n//  rate/uprate: 0=2 bar 1=1 bar 2=1/2 3=1/4 4=1/8 5=1/16 6=1/32\n// ============================================================\n\nParam engage(0, min=0, max=1);\nParam rate(1, min=0, max=6);      // stop length\nParam uprate(3, min=0, max=6);    // spin-up length (independent)\nParam spin(0, min=0, max=1);      // 1 = spin back up on release\nParam curve(0, min=-1, max=1);    // 0 = linear, - = gentle start, + = steep start\nParam bpm(120, min=20, max=999);\nParam wet(1, min=0, max=1);\nParam drive(0, min=0, max=1);\n\nData tapeL(1048576);              // ~21 s at 48 kHz, ~10 s at 96 kHz\nData tapeR(1048576);\n\nHistory wpos(0);                  // write head\nHistory rpos(0);                  // read head\nHistory mode(0);                  // 0 = live / releasing, 1 = stopping, 2 = spinning up\nHistory prog(1);                  // stop progress 0 -> 1\nHistory upProg(1);                // spin-up progress 0 -> 1\nHistory s0(0);                    // speed when the spin-up started\nHistory wasOn(0);\nHistory spdHold(1);               // last tape speed (frozen during the release fade)\nHistory xf(0);                    // 0 = live input, 1 = tape head\nHistory lpL(0); History lpR(0);   // tone filter\nHistory dcxL(0); History dcyL(0); // DC blockers\nHistory dcxR(0); History dcyR(0);\nHistory mixS(1); History drvS(0); // smoothed knobs\n\ntapeLen = dim(tapeL);\nmaxLen = tapeLen * 0.5 - 4096;\n\n// smoothing (~5 ms)\nmixS = mixS + (wet - mixS) * 0.004;\ndrvS = drvS + (drive - drvS) * 0.004;\n\n// record every incoming sample onto the \"tape\"\npoke(tapeL, in1, wpos);\npoke(tapeR, in2, wpos);\n\nisOn = engage > 0.5;\n\n// curve exponent: 0.25 .. 1 .. 4\nk = pow(4, curve);\n\n// PULL pressed: grab the tape where the write head is, or - if the tape is\n// still audible (spinning up / fading out) - keep it moving and decelerate\n// from its current speed, like a real transport would\nif (isOn && !wasOn) {\n\tlag = wrap(wpos - rpos, 0, tapeLen);\n\tif (xf > 0 && lag < tapeLen * 0.4) {\n\t\tprog = 1 - pow(clamp(spdHold, 0, 1), 1 / k);\n\t} else {\n\t\trpos = wpos;\n\t\tprog = 0;\n\t}\n\txf = 1;\n\tmode = 1;\n}\n\n// PULL released: spin back up, or snap back to live\nif (!isOn && wasOn) {\n\tif (spin > 0.5) {\n\t\tmode = 2;\n\t\tupProg = 0;\n\t\ts0 = spdHold;\n\t\tif (s0 < 0.06) {          // fully stopped: restart from fresh audio\n\t\t\trpos = wpos;\n\t\t\ts0 = 0;\n\t\t}\n\t\txf = 1;\n\t} else {\n\t\tmode = 0;\n\t}\n}\nwasOn = isOn;\n\n// lengths in samples, from host tempo and the chosen divisions (4/4)\nspb = 60 / bpm * samplerate;\nstopLen = clamp(8 / pow(2, floor(rate)) * spb, 64, maxLen);\nupLen = clamp(8 / pow(2, floor(uprate)) * spb, 64, maxLen);\n\nspeed = spdHold;\nif (mode == 1) {\n\tprog = min(prog + 1 / stopLen, 1);\n\tspeed = pow(1 - prog, k);\n} else if (mode == 2) {\n\tupProg = min(upProg + 1 / upLen, 1);\n\tspeed = s0 + (1 - s0) * (1 - pow(1 - upProg, k));\n\tif (upProg >= 1) {\n\t\tmode = 0;                 // up to speed: fade back to the live signal\n\t\tspeed = 1;\n\t}\n}\nspdHold = speed;\n\n// tape output (cubic interpolation so the pitch glide stays smooth)\ntL = peek(tapeL, rpos, 0, interp=\"cubic\", boundmode=\"wrap\");\ntR = peek(tapeR, rpos, 0, interp=\"cubic\", boundmode=\"wrap\");\nrpos = wrap(rpos + speed, 0, tapeLen);\n\n// fade the slowest part so nothing clicks or sticks as DC\nendGain = clamp(speed / 0.06, 0, 1);\nendGain = endGain * endGain * (3 - 2 * endGain);\ntL = tL * endGain;\ntR = tR * endGain;\n\n// back to live: crossfade in ~15 ms\nxfStep = 1 / (0.015 * samplerate);\nxf = (mode == 0) ? max(xf - xfStep, 0) : 1;\n\nsigL = mix(in1, tL, xf);\nsigR = mix(in2, tR, xf);\n\n// tone: darken as the tape slows, plus a little tape roll-off with drive\ntoneSpd = mix(1, speed, xf);\ncutoff = (250 + 19750 * sqrt(toneSpd)) * (1 - 0.45 * drvS);\na = 1 - exp(-twopi * min(cutoff, samplerate * 0.45) / samplerate);\nlpL = lpL + (sigL - lpL) * a;\nlpR = lpR + (sigR - lpR) * a;\n\n// one-knob tape saturation: asymmetric tanh (even + odd harmonics)\ng = dbtoa(drvS * 24);\nbias = 0.15 * drvS;\nsatL = (tanh(lpL * g + bias) - tanh(bias)) * dbtoa(-drvS * 15);\nsatR = (tanh(lpR * g + bias) - tanh(bias)) * dbtoa(-drvS * 15);\namt = min(drvS * 4, 1);\nwL = mix(lpL, satL, amt);\nwR = mix(lpR, satR, amt);\n\n// DC blocker (bias + slowed tape can leave offset)\nyL = wL - dcxL + 0.9995 * dcyL;  dcxL = wL;  dcyL = yL;\nyR = wR - dcxR + 0.9995 * dcyR;  dcxR = wR;  dcyR = yR;\n\nwpos = wrap(wpos + 1, 0, tapeLen);\n\nout1 = mix(in1, yL, mixS);\nout2 = mix(in2, yR, mixS);\n",
									"fontface": 0,
									"fontname": "<Monospaced>",
									"fontsize": 12.0,
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										20.0,
										60.0,
										610.0,
										500.0
									]
								}
							},
							{
								"box": {
									"id": "g-out1",
									"maxclass": "newobj",
									"text": "out 1",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20.0,
										580.0,
										37.0,
										22.0
									]
								}
							},
							{
								"box": {
									"id": "g-out2",
									"maxclass": "newobj",
									"text": "out 2",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										593.0,
										580.0,
										37.0,
										22.0
									]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"g-in1",
										0
									],
									"destination": [
										"g-code",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"g-in2",
										0
									],
									"destination": [
										"g-code",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"g-code",
										0
									],
									"destination": [
										"g-out1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"g-code",
										1
									],
									"destination": [
										"g-out2",
										0
									]
								}
							}
						]
					}
				}
			},
			{
				"box": {
					"id": "plugout",
					"maxclass": "newobj",
					"patching_rect": [
						20.0,
						460.0,
						55.0,
						22.0
					],
					"numinlets": 2,
					"numoutlets": 0,
					"text": "plugout~"
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [
						"hold",
						0
					],
					"destination": [
						"hold+1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"hold+1",
						0
					],
					"destination": [
						"downgate",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"hold",
						0
					],
					"destination": [
						"upgate",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pullclick",
						1
					],
					"destination": [
						"downgate",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pullclick",
						0
					],
					"destination": [
						"upgate",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"downgate",
						0
					],
					"destination": [
						"pull",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"downgate",
						1
					],
					"destination": [
						"t1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"t1",
						0
					],
					"destination": [
						"pull",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"upgate",
						0
					],
					"destination": [
						"t0",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"t0",
						0
					],
					"destination": [
						"pull",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pull",
						0
					],
					"destination": [
						"p-pull",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"spin",
						0
					],
					"destination": [
						"p-spin",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"spin",
						0
					],
					"destination": [
						"p-active",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"p-active",
						0
					],
					"destination": [
						"uprate",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"rate",
						0
					],
					"destination": [
						"p-rate",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"curve",
						0
					],
					"destination": [
						"s-curve",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"s-curve",
						0
					],
					"destination": [
						"p-curve",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"uprate",
						0
					],
					"destination": [
						"p-uprate",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"drive",
						0
					],
					"destination": [
						"s-drive",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"s-drive",
						0
					],
					"destination": [
						"p-drive",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"wet",
						0
					],
					"destination": [
						"s-wet",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"s-wet",
						0
					],
					"destination": [
						"p-wet",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"metro",
						0
					],
					"destination": [
						"transport",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"transport",
						4
					],
					"destination": [
						"change",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"change",
						0
					],
					"destination": [
						"p-bpm",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"thisdev",
						0
					],
					"destination": [
						"loadtrig",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"loadtrig",
						5
					],
					"destination": [
						"transport",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"loadtrig",
						4
					],
					"destination": [
						"rate",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"loadtrig",
						3
					],
					"destination": [
						"curve",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"loadtrig",
						2
					],
					"destination": [
						"uprate",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"loadtrig",
						1
					],
					"destination": [
						"drive",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"loadtrig",
						0
					],
					"destination": [
						"wet",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"plugin",
						0
					],
					"destination": [
						"gen",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"plugin",
						1
					],
					"destination": [
						"gen",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"gen",
						0
					],
					"destination": [
						"plugout",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"gen",
						1
					],
					"destination": [
						"plugout",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"p-pull",
						0
					],
					"destination": [
						"gen",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"p-spin",
						0
					],
					"destination": [
						"gen",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"p-rate",
						0
					],
					"destination": [
						"gen",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"p-curve",
						0
					],
					"destination": [
						"gen",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"p-uprate",
						0
					],
					"destination": [
						"gen",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"p-drive",
						0
					],
					"destination": [
						"gen",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"p-wet",
						0
					],
					"destination": [
						"gen",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"p-bpm",
						0
					],
					"destination": [
						"gen",
						0
					]
				}
			}
		],
		"dependency_cache": [],
		"latency": 0,
		"project": {
			"version": 1,
			"creationdate": 3590052493,
			"modificationdate": 3590052493,
			"viewrect": [
				0.0,
				0.0,
				300.0,
				500.0
			],
			"autoorganize": 1,
			"hideprojectwindow": 1,
			"showdependencies": 1,
			"autolocalize": 0,
			"contents": {
				"patchers": {}
			},
			"layout": {},
			"searchpath": {},
			"detailsvisible": 0,
			"amxdtype": 1633771873,
			"readonly": 0,
			"devpathtype": 0,
			"devpath": ".",
			"sortmode": 0,
			"viewmode": 0
		},
		"autosave": 0
	}
}