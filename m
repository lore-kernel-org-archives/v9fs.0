Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798267104;
	b=FmINLJ3pb5k7dnzzWhxtg06knXa8w+xYZwsQxxAWHdF0QqjMfaJhGjhvt2K+bjsVWIYd
	 c184fu1m375CQtCOW/dghcUHSQtbaPdAcF6wPhlbiK20qubjikzfVgxL1Y7kKI9UAuWli
	 21p9DfliD9JTllNpgfgi+aqfAQzPE5mffdQhzCuYeSFBFr2EGIpn3LlubcW0rpX8PajqH
	 Ni4Ozz1AhKN6gtemNHL5bQBor9zOvWVJlqSmooUTU/jFZBb/1vuzSbxbYOQSpj6HJGu9W
	 d1G9qN2rHwxhyBHJuIlwVlC/CAIzQCl8tk5bSja9jwSYSf2fl71EB7hub4i0grisBfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798267104;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:
	 Message-ID:To:Cc:In-Reply-To:References:Date:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=kjETfeDZXgYCCzuk7UMszM8eGbzMy41z5BBO3YNqM7s=;
	b=HC5w/qmKA0v/GbwwoOzLkN1c6tWI9CkH4B5Ma8XZcUTAzgPFOVwU4j+PFj7EYCL9V8EO
	 Y2COjNad5u0M4GFr83UJw+kVSvIcihrSIhhf+tguecp6p5Ss8IL5nqoXdo7jsNbxJq44i
	 QxLizcsTVFVyRw/AW5FrLzsrcP1hMB8XXJplny0ayq/YXd/4eAXFfXBLsX1vf/TCZdN46
	 vybutEtSXis1CyuEbXTEiVLkwMfIheN83RikXlnNFUC9/NfWEo1NDIsud1i5O9CZso3a5
	 Jyn3VhrrqLD9xq2aTbqQvduchyns8vyanqV1rEoWpINFFz9Vg8f7Z+NL08mJNoX8bCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=bAgUBTgG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.23
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010023.outbound.protection.outlook.com [52.103.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4872A606A326
	for <v9fs@lists.linux.dev>; Sat, 26 Dec 2026 06:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4872A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=bAgUBTgG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=voJ5axENYGgbmY/phvof7C4UuzxblZ9bX7IEglaFcq04jc7hsQAVbLONWpFDrQkrDJO380icaDQDoep0m2An+R1lCORIVYH8vWwWDciG/tu0FKQv4ku7ji4dFEXSYpMCi6d1JaOtNFOnYZn85JtnfadI2r4Lc63gGXAgQxPUT4Z/i/CdnGemojy9+Vawvi1usonZ4EkkOZE3Ry3jDgTTV/29YZWrWoGCBkPckA0kP0kr7T9A/cxOMbKhfmo6crTD1hxY0cU8Oizru846j6k57rXZ3rI20JdlWcWRmyGuJHSvSrwXjhbQJn19+/5JnH7pMwlqTkP7LqICL98k/wAbZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kjETfeDZXgYCCzuk7UMszM8eGbzMy41z5BBO3YNqM7s=;
 b=iUbqFKCzXvkr5kLroh4lEjpzMSw5pa6QjSEKHqX5iMS+xkEZMIZF8Ckawh9zS+axwoj9sSgsr5tZkmcbxWmR4qlXrOYMaPs0eRRDy0bkEp5+Vyx5VcjK8Alf0ZH+y2RhnXjkfEveWUBMzICClpMGMtpG0F9DgOVF0vSzFydSyVUuNb6Jrj3rMXK9DpEjLy6iU5n/rHICgT1+fECgf9d3N5SzhUNDbJv7ekH6UrwN/rxKWzexgKZEvR7n9kH+GBLkpMaL84dLyunHJdUQJ0rBpO/Ht77jhq8NTnEHo1D5TCW+koseVVMCFclG09BmAQeQoDF/dk0rYLwXxEzKGhYNkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kjETfeDZXgYCCzuk7UMszM8eGbzMy41z5BBO3YNqM7s=;
 b=bAgUBTgG3ZnpQRQxjaGw3xZ2m6P5PK+JYsem31uekyw10diQkKaQx8E2d7qUQCj/8bft9jRM5ACvl3aiuP7/96IqdIycZM722zHJoUaEuUOpTKlaudFxXrYLL/onHGg4hLhxzNSI2IV5Ck2R9fAcIffEA8PIIhmUfs9mwvCiSMRrM8BkJRH2I2AZ6WVaoPB6OwpphZgiv1dZozGFImNOqvdAp1/t4+MPhBdujYZDtQ+Gd8FDAGOlfIFRcqQF9gTsGVcuYBvQNVLJXaFRLA84cxWOGp3/07CZqwgVWmYXt+CqbKhLAoRSpC3HUdNTL7hwg8mJOfMMj4UnuIy84K4zXw==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by OS7PR01MB11613.jpnprd01.prod.outlook.com (2603:1096:604:240::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sat, 26 Dec
 2026 06:38:19 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 06:38:18 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH]_fs/9p:_Also_drop_APPEND_for_O=5FRDWR_o?=
	=?us-ascii?Q?pens_when_writeback_cache_is_used?=
Message-ID:
 <OS3PR01MB102515F828342838B4FC08B43E724A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Dominique Martinet" <asmadeus@codewreck.org>
Cc: "Jiaming Fan" <fan.jiaming@hotmail.com>, 
	"Eric Van Hensbergen" <ericvh@kernel.org>, 
	"Latchesar Ionkov" <lucho@ionkov.net>, 
	"Christian Schoenebeck" <linux_oss@crudebyte.com>, 
	"Tingmao Wang" <m@maowtm.org>, <v9fs@lists.linux.dev>, 
	<linux-kernel@vger.kernel.org>
In-Reply-To: <ay6SigX6XootTlks@codewreck.org>
References: <OS3PR01MB1025110F9268C45CC05DCF0DAE725A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
	<OS3PR01MB102513C24A5377E3D71036DC0E725A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
	<ay6SigX6XootTlks@codewreck.org>
Date: Sat, 26 Dec 2026 06:38:13 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TPYP295CA0005.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:9::15) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <f95d9514-3262-45a1-b1b2-c6d191cb6920@milk.local>
X-Mailing-List: v9fs@lists.linux.dev
List-Id: <v9fs.lists.linux.dev>
List-Post: <mailto:v9fs@lists.linux.dev>
List-Help: <mailto:v9fs+help@lists.linux.dev>
List-Subscribe: <mailto:v9fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:v9fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:v9fs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|OS7PR01MB11613:EE_
X-MS-Office365-Filtering-Correlation-Id: 542788f8-910c-4f0a-de75-08df631ad3ca
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24021099003|55001999006|8060799015|25010399006|19110799012|12121999013|8022599003|25031999004|15080799012|23021999003|24121999003|22091999003|6090799003|5072599009|261223233016899003|3071699003|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?WVZBamZ2NVU2SFAzNWV3RFpINHQxQllkSm0xeUV4Y3F3amlZdUZ6Y0JNVEVG?=
 =?utf-8?B?L3A1Q3VLL2dlUXJyTk9FWFFOM1N1bDZZQzY5RzJ6bzkydWZnRGRQb3ZqWHN5?=
 =?utf-8?B?dEgyL2grYlR0MTROK3EzSTB3endXSXdVQ2hPcGo4Y3E4Ynd1anhXZGhqMzE1?=
 =?utf-8?B?eVUxVG5zRFFUL3VhYjhIVU9MYjVKTWx5aUlrZW9TMVpTUXRKTzk3WHNmZ3NX?=
 =?utf-8?B?SFAwWTdwRm1yZytIN2p0OG1sYXJxWG9nbHF5MXNQUUNRVnpZWklSZE9wSmZH?=
 =?utf-8?B?ci9JRklwRkdDU3dqcENoeXBGS3VsdUZsOHdNMjRkQXprMlV3R3JtektqdkV1?=
 =?utf-8?B?YkRoY3BLYlBQL3JBZVZJamw0TzRUeDRaVHJIb25Yd1QxZkdqeGsyUE03U1F4?=
 =?utf-8?B?M1h4Z0ZCeUlxT001RHpzVUVReUlNaVlMeHZKYTltU0lGKzVSM1Bza2lzcTZM?=
 =?utf-8?B?SFNGSWVZQm9TZkN2cTFoMW9nOUNDdkZLL2RqTFZmRGRsb0EwN2syKzlqUjRK?=
 =?utf-8?B?QTJsK0NneUNyN0M3ZXZuVytPYU1ieit1WXcxQ2ZSZE1EMituTUc1dnQ4WmMx?=
 =?utf-8?B?UlVoMHE0OWNrTDVXYXJka1ZIMmZYa0xjNFhXSXZmK1MyMm5HSmtvYmlrVEZT?=
 =?utf-8?B?aVlwbi9mWjAxMHRRaEhiQVU2WDlqN3NTcXpXVTJtbHB4UlhraW40R1E1Yytl?=
 =?utf-8?B?SFdkd1FPYjBlbXJUUkJzOU9qSmd1N05rNHFJVmQ4M0QyUzQzN0dJQlF1dHc3?=
 =?utf-8?B?SXlGbDFBdEhkejNBQ1Y4UHNjQUpJTVdWRUY2T25wcUYrN3BYK1NUZ090QjlM?=
 =?utf-8?B?M1FyNzJ6SFhrQllvbmhCWmdLSVNOaUROOTBzYm5mcjRpU1NnS2xnczZyTWhF?=
 =?utf-8?B?SThDKytXWkVNczNxUE5LdnNKdGdZd1l0TW44ZVl1cWFGK0Jvb2RmeU5XUzFY?=
 =?utf-8?B?SGpHTm5CTzltdW9XemxWYnlUUUltNHNoeXFyd2pyZDZCTk5YMmFHL2puSGI4?=
 =?utf-8?B?dEJqT3pIOUtHRkZrZzNvUjhRQ3VTZmhXdGZ0ektXOWR3V2ZMSGFrbEM5SEVR?=
 =?utf-8?B?WkFtSE5odlNVcVNZQ0gwalBhblRqc005YUFSZm1hQTl3TmxKSnN6NDRadWJ2?=
 =?utf-8?B?ZmZjV2VGbTdFK1JxdUg4YkgzMnBIeUszUkVGZk5JRUlaeXE4N1FxNG50V2lJ?=
 =?utf-8?B?KzVrN2lyMEZCYjBiOGd5SlpFVEU2RUZPZ04yT1JaSnlFNFVoV1FxQW9VT3JQ?=
 =?utf-8?B?RkZLUlJGdGNyV252L1F2aWVMTEhOak13QjM0TVFIYzJUOUM2ZnhCVVJQQktr?=
 =?utf-8?B?dlN5Q1NIQ0VtWXJDQUpydGQ1QlRaQXhXWWs1QW1lYzdUKzdrdnVvd3NyYjJx?=
 =?utf-8?B?SEY3aGV3aW1TbDk4dDVpRXBkdVNSWTBPSzdYTkNiMVN4UFMzVFJPaWp0d3RZ?=
 =?utf-8?B?OEtnMWxjOEEva3pKK0ZxRzN5S2xtN202YlIwZjV0b2JtdnpvaExJNHlZazJD?=
 =?utf-8?B?WldEWjUxT1BQRmwvUUs5Vnkrc0Qrc08zbWp1ak1GTWR1amhpa2FWdjJ1ZTBy?=
 =?utf-8?B?bFFrQT09?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dmNOZGllN3dwWitVMEFVbkVDYlhNeWdKd1NQUDNyL0Y1cERuRWFBRDJYTEVm?=
 =?utf-8?B?SWhFcG1hZHpZMWFBRGlhMjFtcDJIak9XdkpBWkJrREJNZ1hsSnZvRklvbFNX?=
 =?utf-8?B?ZFBoN2NHNXZCWHFLZnJxb256akxVVkY2SWpBMFR2TDdCQXl6eXdxS3A0bnRG?=
 =?utf-8?B?M2pQT2JxelI3L2N1ZmxTVUlIU2l1N0RqazJkd21SZk9NSG5xbVA5OHdoL0Mz?=
 =?utf-8?B?SFk3SXZqWjJvTGpuWmROU1lTUWM2dnByRDdocjZ3R1VnaE5TL1c4dnROSGc3?=
 =?utf-8?B?NkswYUgxMHAvZVlaZzlRMEhtVS9HM2wyZlBrakpORUtFTmU0ZnF1SVhOMmhy?=
 =?utf-8?B?VTE5alR2OXNxMEk0RUJISmlMZ1QrMjM5TzZDRXJrWUlPWmROV0MrL0xzWEVE?=
 =?utf-8?B?M0JDcHdVV0ZPQURwNGlQdGRhbmlQalM4N2VwQzVYQWNnZlJMOVRPb1Y4UUJx?=
 =?utf-8?B?dEMrREEwY0tHcXlNaklESTI2NERoWUFkZmlCSkJPbDFudTgrUEQ2d2hMaDNx?=
 =?utf-8?B?R1hLQ0ZTMm1SZ3p0dFF6ODh4QmdLK2VjcjBJRWg4ekZKdGR5ZzNEYUZXRk9w?=
 =?utf-8?B?cUs1enlhTDl0NS9VTFpCdWdzN0YybENsRFNHaHNWZ0RNTVZhRjNXbHVnUHdq?=
 =?utf-8?B?TEh3T1VYaG5XVjFPZ2xKbGxPbzhMWUxjOWZiZjVUZDdmcEdZQTVmNlFvKy9a?=
 =?utf-8?B?dHNjalhvZjVjT0p4YzhzdWFIcEJsSnNMenYrelBwNEM2ejQzU05keGp0S09X?=
 =?utf-8?B?QUtnSnVSd2E4a3VEOW5PL2FvUVpmK2dPRjlWMGZoTHAxeFA5Qzd6RTdJMkF5?=
 =?utf-8?B?NXB2cjRnb0MyNHB4bmRvdVlhS28wMXFqZkIyVERaSXh2bEFGQ3oySDB6cGhN?=
 =?utf-8?B?bDVydXgzNFh4eEpNKzBvSmIybGpORXlaeE1vM3BLbjEyS09qTDM1clR5MzNW?=
 =?utf-8?B?M3FzV0tGZVZXUFRtNUlvSmhpeVdsNDI2VXNjK0Fxa2hVR2F0dVBObTE2aFoz?=
 =?utf-8?B?amZkdVhQb1JMV3cvZkxPTXZQek9obUtJdDdYOVR3OUtPVzBHU1lyU3RQeFhI?=
 =?utf-8?B?TTB6dFJzNUtCMGgwbDI4SGtWNFNxY1FNWnNhOVZXQXQ3OXRFakVGTm0yVm9C?=
 =?utf-8?B?aHVGd0NyMDNjakZzOE9GRG16QXJobHBtYkNZcTQ3dHRQblFyUXFTNFlwRERB?=
 =?utf-8?B?RkMwRnp5LzMwakxvTUc4Uk9Sam9pN21CWEFEQ1NUQkRZR2NLQnRzYlFZamxH?=
 =?utf-8?B?ZGJNZVdVNFRlR1A2Q1RoNlVUdStEdCtudExnVHFiWDRBMkR5bVhkcHAxQjBU?=
 =?utf-8?B?WmpOZXFvUDA5eWxmZ3gvS1RTQkZVK2VkQWVzVTVNM3RZanhOVE1Ja1NOSnVG?=
 =?utf-8?B?Wmh0aG5BczQ0ZDY3UnY3MkVqdEVrTVREempDVFoxVUY4SSs3OExUdE84YUt0?=
 =?utf-8?B?a2lyTDBsVXMva3ZWc3Y4dkZmcEVPNTFlS3FyNTFOYytFcGJhdUcrZ1BiK0pO?=
 =?utf-8?B?ZTVDYlNVNDY1dHNtZkxDSWtIVU1MUWtqT21zTG9yNVRpc2NDNmRRNE96TFJS?=
 =?utf-8?B?bWJvU1BGUmpYRFhxM2gvMUcrUjBiVlBveW9qUlFvSGNkTmxPV2kvaTF5Wm00?=
 =?utf-8?B?SlBQQS9NMmpZVGwxTE9WRVB4ZVB0dkUvbmpQVU9rdzNqcTRDMGJtM1pyQzdu?=
 =?utf-8?B?akxvZEJ3MERRaWxQMXRYQ1BPK2xibXVxTG9JMlljWjVDUTNqSlJrdWdYQ0l3?=
 =?utf-8?B?cmc5dVRRTTZJOElFSFJ5aW9LY3RlbmtIQXd1Uy9EaTRCaGVwRUJEU1ByWEtZ?=
 =?utf-8?B?R3M0RXpUUFIxVEJOVkNyNEU1bWxiNDIrcU5aaEV2SldnRzNVdHUyWEFnVzF5?=
 =?utf-8?B?T0NibUwrenZwNW1zdlZvWkV0YVJSaXdQUTU4WVB1ZUVtZDVYa3lKZGNTL3Fn?=
 =?utf-8?Q?hAEH7aIg9FAyvQILLiyJbr5WobtOkG7S?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 542788f8-910c-4f0a-de75-08df631ad3ca
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 06:38:18.8583
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB11613

The key of the issue is that the cache belongs to the file, and it doesn't =
know which fid the data came from.

Here is an example with two program, A & B
prog action cache file
A open(O_RDWR|O_APPEND) - -
A write("1234") 1234 -
A fsync 1234 1234
A write("5678") 12345678 1234
B open(O_RDWR|O_APPEND|O_DIRECT) 12345678 1234 <- B's fid is now first
A close 12345678 123412345678 <- bug!

b6f0f0dc85ef ("netfs: Serialise unbuffered O_APPEND writes") makes "check t=
he length" and "write" a single operation,
so writers on the same client no longer overwrite each other. It's in mainl=
ine but not in 9p-next yet, so this patch needs it first

Unlike virtiofsd, which allows for a per-write decision on whether to appen=
d, 9p write requests have no way to say "append this time", only open does.
So removing APPEND entirely in writeback modes is the simplest approach, an=
d also the least error-prone.

Unfortunately, I don=E2=80=99t have any other email addresses I regularly u=
se, but no need to forward your replies to me, I'll read them on lore.

Thanks for reviewing my patch even on holiday, Merry Christmas :)

> Jiaming Fan wrote on Fri, Dec 25, 2026 at 09:07:03AM +0000:
> > > Commit a63dd8fd1379 ("fs/9p: Don't open remote file with APPEND mode =
when
> > > writeback cache is used") only handles O_WRONLY. If a file is opened =
with
> > > O_RDWR | O_APPEND, for example by fopen("a+"), APPEND is still passed=
 to
> > > the server.
> > >
> > > This corrupts files with QEMU as the server. QEMU opens the file with
> > > O_APPEND, and pwrite() on such a file ignores the offset on Linux, so
> > > writeback of a cached page goes to the end of the file instead of whe=
re
> > > the page belongs. With cache=3Dmmap, on a new file:
> > >
> > >   write "one\n", fsync, write "two\n", fsync
> > >
> > >   expected: one\ntwo\n
> > >   got:      one\none\ntwo\n
> > >
> > > Drop APPEND for O_RDWR too. If the server refuses that open,
> > > v9fs_file_open() retries with the original flags, same as for O_WRONL=
Y.
> > >
> > > Fixes: 4eb3117888a9 ("fs/9p: Rework cache modes and add new options t=
o Documentation")
> >
> > Thanks sashiko bot, this fixes are wrong
> >
> > So, Dominique, what do you think?
> >
> > Is this worth fixing, and does dropping APPEND for O_RDWR too look ok t=
o you?
> >
> > If this approach is ok, I will post polished v2
>
> I don't really care about the fixes tag (didn't check but both commits
> got in around the same time so it'll get picked up with same versions),
> but the [high] priority comment is correct (I think, from <2 mins
> looking at it), and the current fix for O_WRONLY was bad wrt direct/sync
> IO, so please send two commits for v2:
> - one to only disable O_APPEND if P9L_DIRECT/NOWRITECACHE isn't set (see
> v9fs_fid_add_modes()) and
> - one for O_RDWR (which is indeed something that needs to be fixed, so
> thank you for the patch!)
>
> Thanks,
> --
> Dominique Martinet | Asmadeus
>
