-- Alliance Sailors (36176) in phase 179, matched to the retail spawns: positions, poses (sitting, drinking) and random
-- movement as retail; the spawns retail does not have go, the missing ones are added.
DELETE FROM `creature` WHERE `guid` IN (391115,391164,391289,391291,391293,391294,391295,391296,391297,391298,391299,391301,391302,391303,391304,391307,391308,391309,391312,391313,391314,391315,391316,391317,391318,391319,391320,391321,391322);
DELETE FROM `creature_addon` WHERE `guid` IN (391115,391164,391289,391291,391293,391294,391295,391296,391297,391298,391299,391301,391302,391303,391304,391307,391308,391309,391312,391313,391314,391315,391316,391317,391318,391319,391320,391321,391322);
UPDATE `creature` SET `position_x`=919.4531,`position_y`=3851.2500,`position_z`=0.1547,`orientation`=2.1817,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391156;
UPDATE `creature` SET `position_x`=958.1840,`position_y`=3884.8699,`position_z`=-1.7104,`orientation`=0.8378,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391049;
UPDATE `creature` SET `position_x`=909.6111,`position_y`=3926.5703,`position_z`=-1.4425,`orientation`=3.0020,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391260;
UPDATE `creature` SET `position_x`=898.6996,`position_y`=3927.7500,`position_z`=0.7338,`orientation`=3.7176,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391272;
UPDATE `creature` SET `position_x`=895.3038,`position_y`=3925.0696,`position_z`=-1.4433,`orientation`=0.8727,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391276;
UPDATE `creature` SET `position_x`=973.6198,`position_y`=3902.5496,`position_z`=0.1474,`orientation`=4.3110,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391096;
UPDATE `creature` SET `position_x`=935.3785,`position_y`=3814.0598,`position_z`=-1.5236,`orientation`=4.3633,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391138;
UPDATE `creature` SET `position_x`=976.5121,`position_y`=3869.9895,`position_z`=-1.3849,`orientation`=5.8294,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391063;
UPDATE `creature` SET `position_x`=973.8038,`position_y`=3856.2605,`position_z`=-1.4781,`orientation`=0.9076,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391071;
UPDATE `creature` SET `position_x`=934.3646,`position_y`=3807.6104,`position_z`=0.1729,`orientation`=1.9722,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391148;
UPDATE `creature` SET `position_x`=897.1511,`position_y`=3932.5894,`position_z`=0.8632,`orientation`=4.4855,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391278;
UPDATE `creature` SET `position_x`=946.1771,`position_y`=3851.0894,`position_z`=-1.4106,`orientation`=5.8294,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391093;
UPDATE `creature` SET `position_x`=1015.3594,`position_y`=3824.2795,`position_z`=-1.4430,`orientation`=1.3090,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391079;
UPDATE `creature` SET `position_x`=987.3489,`position_y`=3826.9392,`position_z`=9.0746,`orientation`=0.0000,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391073;
UPDATE `creature` SET `position_x`=930.8195,`position_y`=3806.8706,`position_z`=0.6874,`orientation`=3.5256,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391178;
UPDATE `creature` SET `position_x`=921.5312,`position_y`=3849.5808,`position_z`=0.1546,`orientation`=5.0091,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391122;
UPDATE `creature` SET `position_x`=1027.3507,`position_y`=3751.7395,`position_z`=0.6696,`orientation`=4.8869,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391233;
UPDATE `creature` SET `position_x`=902.9670,`position_y`=3897.0591,`position_z`=-1.4942,`orientation`=3.2463,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391258;
UPDATE `creature` SET `position_x`=974.4705,`position_y`=3825.4392,`position_z`=8.7555,`orientation`=2.5482,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391091;
UPDATE `creature` SET `position_x`=1102.5591,`position_y`=3833.9297,`position_z`=0.1548,`orientation`=1.5010,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391246;
UPDATE `creature` SET `position_x`=920.7483,`position_y`=3848.4609,`position_z`=0.6851,`orientation`=4.1713,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391181;
UPDATE `creature` SET `position_x`=980.1614,`position_y`=3864.5791,`position_z`=0.1082,`orientation`=0.8901,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391056;
UPDATE `creature` SET `position_x`=933.1215,`position_y`=3807.1909,`position_z`=0.1610,`orientation`=1.8326,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391158;
UPDATE `creature` SET `position_x`=981.2639,`position_y`=3867.8411,`position_z`=0.6638,`orientation`=0.8901,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391047;
UPDATE `creature` SET `position_x`=1024.9791,`position_y`=3753.2292,`position_z`=0.1332,`orientation`=5.4454,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391232;
UPDATE `creature` SET `position_x`=972.5139,`position_y`=3899.7812,`position_z`=0.1519,`orientation`=3.5256,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391120;
UPDATE `creature` SET `position_x`=900.1719,`position_y`=3929.5486,`position_z`=0.3235,`orientation`=3.9270,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391275;
UPDATE `creature` SET `position_x`=998.5746,`position_y`=3793.9314,`position_z`=-1.5097,`orientation`=4.9218,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391110;
UPDATE `creature` SET `position_x`=877.1927,`position_y`=3894.2986,`position_z`=0.1041,`orientation`=3.5081,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391277;
UPDATE `creature` SET `position_x`=978.3108,`position_y`=3863.7214,`position_z`=0.4998,`orientation`=0.8901,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391048;
UPDATE `creature` SET `position_x`=982.6077,`position_y`=3866.9514,`position_z`=0.6604,`orientation`=0.8901,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391083;
UPDATE `creature` SET `position_x`=1012.7587,`position_y`=3788.4993,`position_z`=-1.4751,`orientation`=3.4558,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391140;
UPDATE `creature` SET `position_x`=962.8055,`position_y`=3904.5286,`position_z`=-1.7297,`orientation`=5.8294,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391099;
UPDATE `creature` SET `position_x`=919.2430,`position_y`=3849.1016,`position_z`=0.6711,`orientation`=4.4506,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391161;
UPDATE `creature` SET `position_x`=971.4774,`position_y`=3814.4385,`position_z`=3.3148,`orientation`=2.8274,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391094;
UPDATE `creature` SET `position_x`=1020.3212,`position_y`=3790.8411,`position_z`=-1.5150,`orientation`=4.8520,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391128;
UPDATE `creature` SET `position_x`=1025.5416,`position_y`=3857.6597,`position_z`=0.1083,`orientation`=4.1713,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391095;
UPDATE `creature` SET `position_x`=1106.6788,`position_y`=3825.7588,`position_z`=-1.4916,`orientation`=1.9373,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391236;
UPDATE `creature` SET `position_x`=933.7170,`position_y`=3810.2317,`position_z`=0.1964,`orientation`=1.0647,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391124;
UPDATE `creature` SET `position_x`=922.6979,`position_y`=3853.2317,`position_z`=0.5307,`orientation`=4.3982,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391129;
UPDATE `creature` SET `position_x`=883.5399,`position_y`=3923.7683,`position_z`=-1.3478,`orientation`=2.8100,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391280;
UPDATE `creature` SET `position_x`=1016.0191,`position_y`=3854.2415,`position_z`=-1.4718,`orientation`=0.4189,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391057;
UPDATE `creature` SET `position_x`=1025.4410,`position_y`=3862.5486,`position_z`=0.3823,`orientation`=1.5882,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391052;
UPDATE `creature` SET `position_x`=981.3594,`position_y`=3834.7283,`position_z`=3.3135,`orientation`=4.9218,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391064;
UPDATE `creature` SET `position_x`=993.9080,`position_y`=3848.0581,`position_z`=15.5031,`orientation`=1.0647,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391077;
UPDATE `creature` SET `position_x`=921.8611,`position_y`=3851.7119,`position_z`=0.1341,`orientation`=4.2586,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391143;
UPDATE `creature` SET `position_x`=920.1146,`position_y`=3852.8281,`position_z`=0.1651,`orientation`=2.8274,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391153;
UPDATE `creature` SET `position_x`=975.9445,`position_y`=3901.1719,`position_z`=0.6743,`orientation`=0.4538,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391097;
UPDATE `creature` SET `position_x`=999.0035,`position_y`=3781.9619,`position_z`=0.6546,`orientation`=4.2761,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391142;
UPDATE `creature` SET `position_x`=919.4653,`position_y`=3920.9480,`position_z`=-1.4276,`orientation`=2.7751,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391259;
UPDATE `creature` SET `position_x`=949.6528,`position_y`=3832.3220,`position_z`=-1.4688,`orientation`=4.1364,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391059;
UPDATE `creature` SET `position_x`=982.2691,`position_y`=3865.5920,`position_z`=0.1343,`orientation`=3.4732,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391053;
UPDATE `creature` SET `position_x`=1000.9184,`position_y`=3782.8315,`position_z`=0.1330,`orientation`=6.2483,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391131;
UPDATE `creature` SET `position_x`=1100.8923,`position_y`=3775.3699,`position_z`=0.6727,`orientation`=4.9742,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391254;
UPDATE `creature` SET `position_x`=899.1493,`position_y`=3931.9524,`position_z`=0.2968,`orientation`=4.4855,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391266;
UPDATE `creature` SET `position_x`=948.0938,`position_y`=3816.4775,`position_z`=-1.4118,`orientation`=3.6477,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391106;
UPDATE `creature` SET `position_x`=916.7066,`position_y`=3853.7275,`position_z`=-1.4769,`orientation`=6.0388,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391150;
UPDATE `creature` SET `position_x`=943.9062,`position_y`=3848.5425,`position_z`=-1.4615,`orientation`=3.0543,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391086;
UPDATE `creature` SET `position_x`=886.5538,`position_y`=3909.6926,`position_z`=-1.4227,`orientation`=4.1713,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391279;
UPDATE `creature` SET `position_x`=920.8090,`position_y`=3848.5374,`position_z`=0.6764,`orientation`=4.3633,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391170;
UPDATE `creature` SET `position_x`=1026.3420,`position_y`=3861.4783,`position_z`=0.6574,`orientation`=1.6581,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391060;
UPDATE `creature` SET `position_x`=934.9149,`position_y`=3810.7473,`position_z`=0.6273,`orientation`=1.2915,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391141;
UPDATE `creature` SET `position_x`=916.3021,`position_y`=3819.8628,`position_z`=-1.4634,`orientation`=3.9270,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391182;
UPDATE `creature` SET `position_x`=972.1424,`position_y`=3901.8628,`position_z`=0.1482,`orientation`=5.7770,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391102;
UPDATE `creature` SET `position_x`=942.0504,`position_y`=3884.0129,`position_z`=-1.4960,`orientation`=0.5061,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391119;
UPDATE `creature` SET `position_x`=1026.5330,`position_y`=3750.6199,`position_z`=0.3658,`orientation`=4.9218,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391230;
UPDATE `creature` SET `position_x`=1021.7674,`position_y`=3852.0486,`position_z`=-1.4279,`orientation`=1.0297,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391065;
UPDATE `creature` SET `position_x`=999.2500,`position_y`=3808.4470,`position_z`=-1.4635,`orientation`=4.7647,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391051;
UPDATE `creature` SET `position_x`=992.2604,`position_y`=3841.7830,`position_z`=13.9183,`orientation`=3.7176,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391055;
UPDATE `creature` SET `position_x`=1099.9497,`position_y`=3834.3030,`position_z`=0.4967,`orientation`=0.8203,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391240;
UPDATE `creature` SET `position_x`=1004.3195,`position_y`=3783.0530,`position_z`=-1.4984,`orientation`=2.8972,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391135;
UPDATE `creature` SET `position_x`=1097.2274,`position_y`=3786.3984,`position_z`=-1.5663,`orientation`=4.9218,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391234;
UPDATE `creature` SET `position_x`=975.4114,`position_y`=3902.6770,`position_z`=0.6741,`orientation`=0.4014,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391107;
UPDATE `creature` SET `position_x`=899.3646,`position_y`=3926.9331,`position_z`=0.3264,`orientation`=3.5779,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391273;
UPDATE `creature` SET `position_x`=934.7882,`position_y`=3862.2769,`position_z`=-1.4880,`orientation`=3.7874,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391098;
UPDATE `creature` SET `position_x`=1100.7986,`position_y`=3835.6528,`position_z`=0.1593,`orientation`=6.0912,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391242;
UPDATE `creature` SET `position_x`=1095.8004,`position_y`=3841.9731,`position_z`=-1.5086,`orientation`=5.7770,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391237;
UPDATE `creature` SET `position_x`=1000.6632,`position_y`=3788.0400,`position_z`=0.1814,`orientation`=1.6930,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391121;
UPDATE `creature` SET `position_x`=974.2031,`position_y`=3848.6868,`position_z`=-1.6755,`orientation`=1.2043,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391072;
UPDATE `creature` SET `position_x`=1098.3976,`position_y`=3776.9878,`position_z`=0.1152,`orientation`=5.5152,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391253;
UPDATE `creature` SET `position_x`=1026.7223,`position_y`=3756.9524,`position_z`=0.5393,`orientation`=4.9393,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391201;
UPDATE `creature` SET `position_x`=1019.8333,`position_y`=3816.1702,`position_z`=-1.4814,`orientation`=1.4137,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391087;
UPDATE `creature` SET `position_x`=934.7274,`position_y`=3824.4133,`position_z`=-1.3620,`orientation`=4.6077,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391133;
UPDATE `creature` SET `position_x`=1001.7830,`position_y`=3783.9817,`position_z`=0.1664,`orientation`=5.8992,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391136;
UPDATE `creature` SET `position_x`=970.7882,`position_y`=3900.2065,`position_z`=0.4253,`orientation`=3.4907,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391118;
UPDATE `creature` SET `position_x`=1085.5677,`position_y`=3826.5374,`position_z`=-1.4429,`orientation`=0.5061,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391168;
UPDATE `creature` SET `position_x`=1097.2466,`position_y`=3780.3594,`position_z`=0.1768,`orientation`=1.6057,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391243;
UPDATE `creature` SET `position_x`=964.9114,`position_y`=3887.5435,`position_z`=-1.7748,`orientation`=1.0297,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391082;
UPDATE `creature` SET `position_x`=964.7812,`position_y`=3857.5635,`position_z`=-1.5225,`orientation`=0.4712,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391085;
UPDATE `creature` SET `position_x`=1029.1685,`position_y`=3797.2432,`position_z`=-1.4887,`orientation`=4.6251,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391123;
UPDATE `creature` SET `position_x`=1102.3021,`position_y`=3837.1172,`position_z`=0.1378,`orientation`=4.9218,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391239;
UPDATE `creature` SET `position_x`=999.2083,`position_y`=3785.0764,`position_z`=0.1493,`orientation`=5.2534,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391139;
UPDATE `creature` SET `position_x`=936.0156,`position_y`=3810.4436,`position_z`=0.1593,`orientation`=1.9722,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391144;
UPDATE `creature` SET `position_x`=898.2239,`position_y`=3929.0364,`position_z`=0.3561,`orientation`=4.2761,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391274;
UPDATE `creature` SET `position_x`=1026.8594,`position_y`=3755.1736,`position_z`=0.1344,`orientation`=4.7997,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391229;
UPDATE `creature` SET `position_x`=1027.0834,`position_y`=3753.6484,`position_z`=0.1201,`orientation`=4.5204,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391227;
UPDATE `creature` SET `position_x`=880.0452,`position_y`=3896.3237,`position_z`=0.5438,`orientation`=3.5081,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391269;
UPDATE `creature` SET `position_x`=1101.4896,`position_y`=3832.9263,`position_z`=0.5541,`orientation`=3.8921,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391244;
UPDATE `creature` SET `position_x`=896.9427,`position_y`=3909.8638,`position_z`=-1.4208,`orientation`=3.8223,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391264;
UPDATE `creature` SET `position_x`=1099.5817,`position_y`=3774.2734,`position_z`=0.6734,`orientation`=5.4454,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391256;
UPDATE `creature` SET `position_x`=1001.7066,`position_y`=3786.3682,`position_z`=0.4161,`orientation`=4.5204,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391134;
UPDATE `creature` SET `position_x`=974.5035,`position_y`=3900.2761,`position_z`=0.1475,`orientation`=2.5831,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391111;
UPDATE `creature` SET `position_x`=1098.8507,`position_y`=3775.7439,`position_z`=0.1060,`orientation`=5.4105,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391255;
UPDATE `creature` SET `position_x`=895.8837,`position_y`=3907.3040,`position_z`=-1.4923,`orientation`=3.8048,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391261;
UPDATE `creature` SET `position_x`=1105.1077,`position_y`=3838.1233,`position_z`=0.3871,`orientation`=0.8901,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391235;
UPDATE `creature` SET `position_x`=951.4219,`position_y`=3894.6060,`position_z`=-1.4246,`orientation`=0.2967,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391113;
UPDATE `creature` SET `position_x`=875.1302,`position_y`=3894.8560,`position_z`=0.6734,`orientation`=3.4907,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391265;
UPDATE `creature` SET `position_x`=980.1163,`position_y`=3866.8359,`position_z`=0.1298,`orientation`=2.5307,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391090;
UPDATE `creature` SET `position_x`=880.5312,`position_y`=3894.5659,`position_z`=0.4691,`orientation`=3.4558,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391268;
UPDATE `creature` SET `position_x`=1022.4722,`position_y`=3774.5234,`position_z`=-1.4584,`orientation`=4.9393,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391185;
UPDATE `creature` SET `position_x`=1027.3923,`position_y`=3856.4565,`position_z`=0.5530,`orientation`=3.9270,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391050;
UPDATE `creature` SET `position_x`=1100.0920,`position_y`=3776.7336,`position_z`=0.1302,`orientation`=3.8746,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391257;
UPDATE `creature` SET `position_x`=1097.0817,`position_y`=3778.9739,`position_z`=0.3908,`orientation`=5.3233,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391250;
UPDATE `creature` SET `position_x`=959.7309,`position_y`=3827.4158,`position_z`=-1.4676,`orientation`=3.7874,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391089;
UPDATE `creature` SET `position_x`=1029.9618,`position_y`=3828.5461,`position_z`=-1.4397,`orientation`=1.7104,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391067;
UPDATE `creature` SET `position_x`=1024.5435,`position_y`=3861.1875,`position_z`=0.6572,`orientation`=1.6581,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391076;
UPDATE `creature` SET `position_x`=1010.6458,`position_y`=3800.6790,`position_z`=-1.4598,`orientation`=4.1190,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391105;
UPDATE `creature` SET `position_x`=988.5677,`position_y`=3848.0557,`position_z`=14.6678,`orientation`=2.5482,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391084;
UPDATE `creature` SET `position_x`=987.4601,`position_y`=3821.2656,`position_z`=8.8326,`orientation`=5.5501,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391062;
UPDATE `creature` SET `position_x`=932.1597,`position_y`=3809.7656,`position_z`=0.1784,`orientation`=5.0964,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391195;
UPDATE `creature` SET `position_x`=1024.2865,`position_y`=3756.3872,`position_z`=0.5696,`orientation`=4.9044,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391214;
UPDATE `creature` SET `position_x`=878.9254,`position_y`=3893.6555,`position_z`=0.1459,`orientation`=3.4558,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391267;
UPDATE `creature` SET `position_x`=875.7083,`position_y`=3893.1355,`position_z`=0.6660,`orientation`=3.4208,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391270;
UPDATE `creature` SET `position_x`=1024.8055,`position_y`=3856.1814,`position_z`=0.5558,`orientation`=4.0317,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391058;
UPDATE `creature` SET `position_x`=983.1528,`position_y`=3828.7847,`position_z`=9.1428,`orientation`=0.9250,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391069;
UPDATE `creature` SET `position_x`=1026.7466,`position_y`=3859.8767,`position_z`=0.1152,`orientation`=3.4907,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391068;
UPDATE `creature` SET `position_x`=995.1545,`position_y`=3839.0947,`position_z`=3.3127,`orientation`=0.0000,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391088;
UPDATE `creature` SET `position_x`=1024.5452,`position_y`=3857.5696,`position_z`=0.1693,`orientation`=4.1713,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391066;
UPDATE `creature` SET `position_x`=1088.1823,`position_y`=3842.0557,`position_z`=-1.5494,`orientation`=2.0944,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391176;
UPDATE `creature` SET `position_x`=925.7170,`position_y`=3837.1450,`position_z`=-1.4594,`orientation`=1.8850,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391145;
UPDATE `creature` SET `position_x`=1034.5660,`position_y`=3787.8169,`position_z`=-1.4961,`orientation`=4.4506,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391147;
UPDATE `creature` SET `position_x`=1104.8490,`position_y`=3836.6650,`position_z`=0.6607,`orientation`=0.8901,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391252;
UPDATE `creature` SET `position_x`=1103.6562,`position_y`=3837.8464,`position_z`=0.6608,`orientation`=0.4189,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391248;
UPDATE `creature` SET `position_x`=1080.4930,`position_y`=3827.4558,`position_z`=-1.5024,`orientation`=0.5236,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391177;
UPDATE `creature` SET `position_x`=889.8924,`position_y`=3897.7048,`position_z`=-1.4291,`orientation`=3.4208,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391263;
UPDATE `creature` SET `position_x`=963.1215,`position_y`=3896.1848,`position_z`=-1.6787,`orientation`=0.4712,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391100;
UPDATE `creature` SET `position_x`=1103.9305,`position_y`=3835.3152,`position_z`=0.1366,`orientation`=2.1817,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391241;
UPDATE `creature` SET `position_x`=930.3177,`position_y`=3808.5852,`position_z`=0.6819,`orientation`=3.4558,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391186;
UPDATE `creature` SET `position_x`=1025.4548,`position_y`=3751.4480,`position_z`=0.6649,`orientation`=4.9916,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391228;
UPDATE `creature` SET `position_x`=1096.1111,`position_y`=3778.0251,`position_z`=0.5656,`orientation`=5.4629,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391245;
UPDATE `creature` SET `position_x`=1024.5052,`position_y`=3754.6875,`position_z`=0.1629,`orientation`=5.4454,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391226;
UPDATE `creature` SET `position_x`=981.1979,`position_y`=3806.9045,`position_z`=3.3155,`orientation`=2.1118,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391080;
UPDATE `creature` SET `position_x`=979.9739,`position_y`=3862.6155,`position_z`=0.5226,`orientation`=0.8901,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391092;
UPDATE `creature` SET `position_x`=1033.6545,`position_y`=3845.2395,`position_z`=-1.3533,`orientation`=2.1991,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391075;
UPDATE `creature` SET `position_x`=878.2778,`position_y`=3895.8655,`position_z`=0.1477,`orientation`=3.5081,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391271;
UPDATE `creature` SET `position_x`=901.3386,`position_y`=3917.1345,`position_z`=-1.4417,`orientation`=1.7453,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391262;
UPDATE `creature` SET `position_x`=1092.0642,`position_y`=3798.9739,`position_z`=-1.3710,`orientation`=2.0595,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391251;
UPDATE `creature` SET `position_x`=1031.2570,`position_y`=3810.2952,`position_z`=-1.4184,`orientation`=1.6755,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391104;
UPDATE `creature` SET `position_x`=1108.3351,`position_y`=3812.2961,`position_z`=-1.5201,`orientation`=0.4538,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391238;
UPDATE `creature` SET `position_x`=1096.0555,`position_y`=3815.7354,`position_z`=-1.4672,`orientation`=1.6406,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391249;
UPDATE `creature` SET `position_x`=1081.0052,`position_y`=3800.6848,`position_z`=-1.4063,`orientation`=2.2340,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391247;
UPDATE `creature` SET `position_x`=992.6111,`position_y`=3844.3386,`position_z`=14.3299,`orientation`=2.8202,`MovementType`=1,`wander_distance`=10 WHERE `guid`=391081;
UPDATE `creature` SET `position_x`=933.1924,`position_y`=3915.4685,`position_z`=13.9023,`orientation`=2.4943,`MovementType`=1,`wander_distance`=10 WHERE `guid`=391172;
UPDATE `creature` SET `position_x`=904.0663,`position_y`=3878.7556,`position_z`=14.8434,`orientation`=3.5809,`MovementType`=1,`wander_distance`=10 WHERE `guid`=391157;
UPDATE `creature` SET `position_x`=917.4005,`position_y`=3881.5708,`position_z`=3.2212,`orientation`=5.5183,`MovementType`=1,`wander_distance`=10 WHERE `guid`=391187;
UPDATE `creature` SET `position_x`=972.3759,`position_y`=3800.0979,`position_z`=14.8452,`orientation`=2.7996,`MovementType`=1,`wander_distance`=10 WHERE `guid`=391108;
UPDATE `creature` SET `position_x`=1060.1360,`position_y`=3831.6340,`position_z`=13.2129,`orientation`=5.2414,`MovementType`=1,`wander_distance`=10 WHERE `guid`=391180;
UPDATE `creature` SET `position_x`=1059.1184,`position_y`=3837.2742,`position_z`=14.7992,`orientation`=2.1323,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391306;
UPDATE `creature` SET `position_x`=909.8065,`position_y`=3876.3245,`position_z`=14.3791,`orientation`=4.2389,`MovementType`=1,`wander_distance`=10 WHERE `guid`=391154;
UPDATE `creature` SET `position_x`=996.1509,`position_y`=3842.7373,`position_z`=14.2853,`orientation`=1.3650,`MovementType`=1,`wander_distance`=10 WHERE `guid`=391070;
UPDATE `creature` SET `position_x`=988.3278,`position_y`=3844.7615,`position_z`=13.9998,`orientation`=3.1437,`MovementType`=1,`wander_distance`=10 WHERE `guid`=391054;
UPDATE `creature` SET `position_x`=969.6591,`position_y`=3798.7385,`position_z`=15.4311,`orientation`=3.7716,`MovementType`=1,`wander_distance`=10 WHERE `guid`=391103;
UPDATE `creature` SET `position_x`=1055.1370,`position_y`=3829.6187,`position_z`=12.9216,`orientation`=2.4116,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391130;
UPDATE `creature` SET `position_x`=1054.0635,`position_y`=3794.4331,`position_z`=2.6120,`orientation`=0.4984,`MovementType`=1,`wander_distance`=10 WHERE `guid`=391173;
UPDATE `creature` SET `position_x`=1058.1609,`position_y`=3839.7349,`position_z`=14.9184,`orientation`=3.8527,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391126;
UPDATE `creature` SET `position_x`=939.8090,`position_y`=3916.4766,`position_z`=15.4085,`orientation`=5.6135,`MovementType`=1,`wander_distance`=10 WHERE `guid`=391179;
UPDATE `creature` SET `position_x`=989.7382,`position_y`=3848.0073,`position_z`=14.6560,`orientation`=5.6034,`MovementType`=1,`wander_distance`=10 WHERE `guid`=391078;
UPDATE `creature` SET `position_x`=1048.6412,`position_y`=3814.5322,`position_z`=8.2188,`orientation`=1.9495,`MovementType`=1,`wander_distance`=10 WHERE `guid`=391125;
UPDATE `creature` SET `position_x`=1059.0853,`position_y`=3819.0154,`position_z`=8.5531,`orientation`=5.6744,`MovementType`=1,`wander_distance`=10 WHERE `guid`=391149;
UPDATE `creature` SET `position_x`=922.1928,`position_y`=3907.2463,`position_z`=8.3515,`orientation`=1.6991,`MovementType`=1,`wander_distance`=10 WHERE `guid`=391160;
UPDATE `creature` SET `position_x`=1063.0885,`position_y`=3784.3850,`position_z`=14.4714,`orientation`=3.5045,`MovementType`=1,`wander_distance`=10 WHERE `guid`=391189;
UPDATE `creature` SET `position_x`=907.2986,`position_y`=3892.1455,`position_z`=3.2222,`orientation`=4.4573,`MovementType`=1,`wander_distance`=10 WHERE `guid`=391188;
UPDATE `creature` SET `position_x`=936.3251,`position_y`=3907.2676,`position_z`=13.1191,`orientation`=0.6118,`MovementType`=1,`wander_distance`=10 WHERE `guid`=391169;
UPDATE `creature` SET `position_x`=1057.7883,`position_y`=3779.7886,`position_z`=15.4953,`orientation`=1.8143,`MovementType`=0,`wander_distance`=0 WHERE `guid`=391231;
UPDATE `creature` SET `position_x`=1066.6621,`position_y`=3797.7166,`position_z`=2.6169,`orientation`=5.5029,`MovementType`=1,`wander_distance`=10 WHERE `guid`=391184;
UPDATE `creature` SET `position_x`=996.5469,`position_y`=3848.5686,`position_z`=15.5091,`orientation`=6.1096,`MovementType`=1,`wander_distance`=10 WHERE `guid`=391074;
UPDATE `creature` SET `position_x`=925.7318,`position_y`=3889.8521,`position_z`=8.5953,`orientation`=3.6040,`MovementType`=1,`wander_distance`=10 WHERE `guid`=391152;
DELETE FROM `creature` WHERE `guid` BETWEEN 44001706 AND 44001710;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`PhaseId`,`PhaseGroup`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`MovementType`,`VerifiedBuild`) VALUES
(44001706,36176,648,4720,4784,'0',179,0,969.4392,3801.2327,14.9105,1.7713,120,10,1,0),
(44001707,36176,648,4720,4784,'0',179,0,1058.1016,3790.3445,13.0173,4.6017,120,0,0,0),
(44001708,36176,648,4720,4784,'0',179,0,1048.9965,3829.1577,14.5937,0.5786,120,0,0,0),
(44001709,36176,648,4720,4784,'0',179,0,1057.0648,3786.0181,13.9746,1.3174,120,0,0,0),
(44001710,36176,648,4720,4784,'0',179,0,1057.5391,3779.5596,15.5465,2.6404,120,0,0,0);
DELETE FROM `creature_addon` WHERE `guid` IN (391156,391049,391260,391272,391276,391096,391138,391063,391071,391148,391278,391093,391079,391073,391178,391122,391233,391258,391091,391246,391181,391056,391158,391047,391232,391120,391275,391110,391277,391048,391083,391140,391099,391161,391094,391128,391095,391236,391124,391129,391280,391057,391052,391064,391077,391143,391153,391097,391142,391259,391059,391053,391131,391254,391266,391106,391150,391086,391279,391170,391060,391141,391182,391102,391119,391230,391065,391051,391055,391240,391135,391234,391107,391273,391098,391242,391237,391121,391072,391253,391201,391087,391133,391136,391118,391168,391243,391082,391085,391123,391239,391139,391144,391274,391229,391227,391269,391244,391264,391256,391134,391111,391255,391261,391235,391113,391265,391090,391268,391185,391050,391257,391250,391089,391067,391076,391105,391084,391062,391195,391214,391267,391270,391058,391069,391068,391088,391066,391176,391145,391147,391252,391248,391177,391263,391100,391241,391186,391228,391245,391226,391080,391092,391075,391271,391262,391251,391104,391238,391249,391247,391081,391172,391157,391187,391108,391180,391306,391154,391070,391054,391103,391130,391173,391126,391179,391078,391125,391149,391160,391189,391188,391169,391231,391184,391074,391152,44001706,44001707,44001708,44001709,44001710);
INSERT INTO `creature_addon` (`guid`,`StandState`,`SheathState`,`emote`) VALUES
(391156,0,1,0),
(391049,0,1,0),
(391260,0,1,0),
(391272,8,1,0),
(391276,0,1,0),
(391096,1,1,0),
(391138,0,1,0),
(391063,0,1,0),
(391071,0,1,0),
(391148,1,1,0),
(391278,0,1,0),
(391093,0,1,0),
(391079,0,1,0),
(391073,0,1,0),
(391178,1,1,0),
(391122,0,1,29),
(391233,0,1,0),
(391258,0,1,0),
(391091,0,1,0),
(391246,1,1,0),
(391181,1,1,0),
(391056,1,1,0),
(391158,1,1,0),
(391047,1,1,0),
(391232,0,1,0),
(391120,0,1,0),
(391275,0,1,0),
(391110,0,1,0),
(391277,0,1,29),
(391048,1,1,0),
(391083,1,1,0),
(391140,0,1,0),
(391099,0,1,0),
(391161,1,1,0),
(391094,0,1,0),
(391128,0,1,0),
(391095,0,1,0),
(391236,0,1,0),
(391124,8,1,0),
(391129,1,1,0),
(391280,0,1,0),
(391057,0,1,0),
(391052,0,1,0),
(391064,0,1,0),
(391077,0,1,0),
(391143,1,1,0),
(391153,8,1,0),
(391097,1,1,0),
(391142,0,1,0),
(391259,0,1,0),
(391059,0,1,0),
(391053,1,1,0),
(391131,0,1,0),
(391254,0,1,0),
(391266,0,1,0),
(391106,0,1,0),
(391150,0,1,0),
(391086,0,1,0),
(391279,0,1,0),
(391170,1,1,0),
(391060,0,1,0),
(391141,8,1,0),
(391182,0,1,0),
(391102,1,1,0),
(391119,0,1,0),
(391230,0,1,0),
(391065,0,1,0),
(391051,0,1,0),
(391055,0,1,0),
(391240,1,1,0),
(391135,0,1,0),
(391234,0,1,0),
(391107,1,1,0),
(391273,8,1,0),
(391098,0,1,0),
(391242,1,1,0),
(391237,0,1,0),
(391121,0,1,0),
(391072,0,1,0),
(391253,0,1,0),
(391201,0,1,0),
(391087,0,1,0),
(391133,0,1,0),
(391136,0,1,0),
(391118,1,1,0),
(391168,0,1,0),
(391243,0,1,0),
(391082,0,1,0),
(391085,0,1,0),
(391123,0,1,0),
(391239,1,1,0),
(391139,0,1,0),
(391144,0,1,0),
(391274,0,1,29),
(391229,0,1,0),
(391227,0,1,0),
(391269,1,1,0),
(391244,1,1,0),
(391264,0,1,0),
(391256,0,1,0),
(391134,0,1,0),
(391111,1,1,0),
(391255,0,1,0),
(391261,0,1,0),
(391235,0,1,0),
(391113,0,1,0),
(391265,1,1,0),
(391090,8,1,0),
(391268,1,1,0),
(391185,0,1,0),
(391050,0,1,0),
(391257,0,1,0),
(391250,0,1,0),
(391089,0,1,0),
(391067,0,1,0),
(391076,0,1,0),
(391105,0,1,0),
(391084,0,1,0),
(391062,0,1,0),
(391195,1,1,0),
(391214,0,1,0),
(391267,1,1,0),
(391270,1,1,0),
(391058,0,1,0),
(391069,0,1,0),
(391068,0,1,0),
(391088,0,1,0),
(391066,0,1,0),
(391176,0,1,0),
(391145,0,1,0),
(391147,0,1,0),
(391252,1,1,0),
(391248,1,1,0),
(391177,0,1,0),
(391263,0,1,0),
(391100,0,1,0),
(391241,1,1,0),
(391186,1,1,0),
(391228,0,1,0),
(391245,0,1,0),
(391226,0,1,0),
(391080,0,1,0),
(391092,1,1,0),
(391075,0,1,0),
(391271,1,1,0),
(391262,0,1,0),
(391251,0,1,0),
(391104,0,1,0),
(391238,0,1,0),
(391249,0,1,0),
(391247,0,1,0),
(391081,0,1,431),
(391172,0,1,431),
(391157,0,1,431),
(391187,0,1,431),
(391108,0,1,431),
(391180,0,1,431),
(391306,0,1,0),
(391154,0,1,431),
(391070,0,1,431),
(391054,0,1,431),
(391103,0,1,431),
(391130,0,1,0),
(391173,0,1,431),
(391126,0,1,431),
(391179,0,1,431),
(391078,0,1,431),
(391125,0,1,431),
(391149,0,1,431),
(391160,0,1,431),
(391189,0,1,431),
(391188,0,1,431),
(391169,0,1,431),
(391231,0,1,0),
(391184,0,1,431),
(391074,0,1,431),
(391152,0,1,431),
(44001706,0,1,431),
(44001707,0,1,0),
(44001708,0,1,431),
(44001709,0,1,431),
(44001710,0,1,431);
-- The sailors in the water swim on retail (UNIT_FLAG_CAN_SWIM); without the swim static flag they sank to the sea floor.
UPDATE `creature_template_difficulty` SET `StaticFlags1` = `StaticFlags1` | 0x10000000 WHERE `Entry`=36176 AND `DifficultyID`=0;

-- The 11 Alliance Sailors on Thrall's boat lie dead on retail: Permanent Feign Death (31261), and they cannot be selected or
-- attacked (unit flags IMMUNE_TO_PC | IMMUNE_TO_NPC | UNINTERACTIBLE, unit flags 2 FEIGN_DEATH, as retail sends them).
UPDATE `creature_addon` SET `auras`='31261', `StandState`=0, `emote`=0 WHERE `guid` IN (391055,391062,391064,391069,391073,391077,391080,391084,391088,391091,391094);
UPDATE `creature` SET `unit_flags`=33555200, `unit_flags2`=1, `MovementType`=0, `wander_distance`=0 WHERE `guid` IN (391055,391062,391064,391069,391073,391077,391080,391084,391088,391091,391094);

-- Warchief's Revenge (14243) is killing 50 of these sailors with Lightning Strike from the cyclone. Retail sends them with no unit
-- flag but the swim flag (given above), so they are hostile and attackable; the base data made them unselectable and immune, and
-- the strike did nothing. The 11 dead ones on Thrall's boat keep their own flags.
UPDATE `creature_template` SET `unit_flags`=0 WHERE `entry`=36176;
-- They never fight back: retail shows no sailor attacking anyone in the whole sniff, so they stay passive while the player kills them.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=36176 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=36176 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(36176,0,0,0,11,0,100,0,0,0,0,0,8,0,0,0,0,1,0,0,0,'Alliance Sailor - On Respawn - Set React State Passive'),
(36176,0,1,0,25,0,100,0,0,0,0,0,8,0,0,0,0,1,0,0,0,'Alliance Sailor - On Reset - Set React State Passive');
