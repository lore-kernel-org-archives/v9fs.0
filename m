Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798189633;
	b=NHLgQk0oUCMwI/R9I/sDnqn74KUzE6QPhoEbWRxKUKW1Yhe0WCYgRa6jwjP1oAYYUvDm
	 qqlNxPZ3atFe/46nqe5c29N9XBJUPUqh0V7tvVw4g5iBs++O+FxCdnLKW+SQCXDOuFVUp
	 Eb7MvhN4ksQ4czdJdAGoFonDtXzUjD9jlgbKzDXyn46prtZ0FO79X4ogiBpgwaWrYkoVR
	 JRI0ne3/nBfj5LaAIcXQyKIBZEOdnFcd2a4X9smy8V312nyTQA72mg+0fEAwCWEdkb8Bb
	 yMLklo3I2wu6LqybZ3YBO5HQ0cRFlgy3GQuaLAsyzjYnTxUajnwN+VJax2I2mpGYXjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189633;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:
	 Message-ID:To:Cc:In-Reply-To:References:Date:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=QI/0cm39PeNYaB+pDKoCgqftx1TN4X0GEnf3gGdxLc0=;
	b=n+0dy3ANnNALh/U5OEFL13ggbU7wIk9ERd8ivVOYgho1VNzRYcofLEtNz/dcOFM5cI/k
	 tLgSdYnP6CUmXVwVWkXkSa3CMD1QTB/LKY3UdY+Y6SRXj7wMek1j8BV6oe2SAm39kb0S9
	 PNRUrlMiKP/KWWP9nxZ2mFD5IoI2ylW0vhb9DlRmEoOKkREASmLjoW6xvpe04ydLFH6Nl
	 h4W1DjoGgUxC8tPiyK2I4j8BSNG9AqVXam7gQbuCgddUlmx7x2TOpiFZ5t2omt67uf/3d
	 7Ipp5UYZPL74yu49IMP/YznhwJzR0MASBZZ3GZYTKdbMlRyPURdKJNpArwQbqLYT8DQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=h1ey5o4g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.35
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazolkn19011035.outbound.protection.outlook.com [52.103.43.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA1C606A326
	for <v9fs@lists.linux.dev>; Fri, 25 Dec 2026 09:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECA1C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=h1ey5o4g
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wV832ukblviZAZGhKYh6tbxGMkfiHdPUBx+1XfbmP7iZSMD0SR28Cyfr8KqPdqsEmKxSYgBsSzkXRxLnecj0KDhrx9s4r/OMrwkaY6u4xQ3/VeunL6/yEU4B8Sx+d/WVL1dc2gd1qKDo09FJaQOk9V36RvpzECjdji/xS7nrB+hu1uIOHylp6iLPoPGz1gMb3os5nORG5Wd4cydfGFV/xHgbBSWS2RloB+zGHMUJEHpUI450w6VrsQnhOY8rQkwtl4hIRPxnnAgLbgCTyNQJCrA0bEsm269n7F3qRZFYRahQRlWJOqcXESqsg0D2XfpUTw0yJ9QFkGyW93LuLFIvBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QI/0cm39PeNYaB+pDKoCgqftx1TN4X0GEnf3gGdxLc0=;
 b=JZQ8893AzAI+MQbOHsn/Cr4ZVLqDUvX/nXgCS7BY+1+lctb0OsY1eXHKzHA4WWKmK+AByCnyaPVFQFQn4o5AIi/f/54NMaNo7OkxhBh8df5SOW1ubP9ZlKGCQfMLl3L8OiCiSSL+xqRbAMpAnYz1r6yx49CLZNDJGAD7h7IT6+Gg2ZwfqhYA5d8zIT/zlnsK9HyNI2J2wtcXwU65ndQR3xONhDOReGvB4kWUV6M6/mhVPMNzt6jZVkkUhh1adzVP78sv4Nck+AC2hDW9Sd1xn6J3u5jyHsJkamblZ0A0iXJLaHuXm7hNpMs5fZAMMtCNywCrzUBK2ax+eR9Pvq96Ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QI/0cm39PeNYaB+pDKoCgqftx1TN4X0GEnf3gGdxLc0=;
 b=h1ey5o4gN0h99ZaVmsGBDKQQZqa2+Vu+/oZBxgo8Lndxaj4qgV/40rtutcIQ7HsgRMIhHr9F9B8xIIMfPT01z9f+vd0C4DQTR0V74T9xY1fTkOLhnlIuFAL8MdVKHEIlDBkMKRLTvuOTthyz3X7tJgzcHMBFsCv5L3k56DgHGfiBTP0S45620A/eGO9QIxoyOW4NOUmQ9vNS1JQlrytI745nnFxMT04LH/NVaUdHpansd3IEwn/zA/RMXTqMdnEAC9myFY2dKiJMwtL48ZWtbVXNRqSZlGUSpX2S6tnLKUR5+fCECXdXDVisrTAsSJvVjAqERC8W7EIHU3+jWKS+Sw==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by OS9PR01MB17101.jpnprd01.prod.outlook.com (2603:1096:604:459::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Fri, 25 Dec
 2026 09:07:07 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0755.011; Fri, 25 Dec 2026
 09:07:07 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH]_fs/9p:_Also_drop_APPEND_for_O=5FRDWR_o?=
	=?us-ascii?Q?pens_when_writeback_cache_is_used?=
Message-ID:
 <OS3PR01MB102513C24A5377E3D71036DC0E725A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Jiaming Fan" <fan.jiaming@hotmail.com>
Cc: "Dominique Martinet" <asmadeus@codewreck.org>, 
	"Eric Van Hensbergen" <ericvh@kernel.org>, 
	"Latchesar Ionkov" <lucho@ionkov.net>, 
	"Christian Schoenebeck" <linux_oss@crudebyte.com>, 
	"Tingmao Wang" <m@maowtm.org>, <v9fs@lists.linux.dev>, 
	<linux-kernel@vger.kernel.org>
In-Reply-To: <OS3PR01MB1025110F9268C45CC05DCF0DAE725A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
References: <OS3PR01MB1025110F9268C45CC05DCF0DAE725A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Date: Fri, 25 Dec 2026 09:07:03 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: SE2P216CA0079.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c6::12) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <06c4045e-9a93-4fb4-9337-9afe8c5a9cbd@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|OS9PR01MB17101:EE_
X-MS-Office365-Filtering-Correlation-Id: 8c239581-925c-4d46-f54e-08df62667345
X-MS-Exchange-SLBlob-MailProps:
	AlkLxVwsndm0VyxXF8Qt58maZsxVls0aCV4fUMb5ZUUhRnoNuphOQz/3oE8dK7WUPtxI15lNXKDjXV0//2T/9o0MWqU0t+HV2knK+n4KyKPm8rorjqp89od5RZgUVvpTlDTirNwmNMNmM7jE1klD7AkW6PMqBfPBPOo1G4vLeWwx86IKF+S8gPynJPRRGW2wTA40elNsv1KRi21dy2hEB4g7QdKy/44NMnnP1C8qKx4/q/Z9rQG8io5AkU/v4LVx+1OS08oAXR/JOVJBcOOVg6sMK0XTaKp2wqzuY+zWKkmZU5sWLml0FKNfgG4g2sXW+ZELs6izHsEYBiuLLhEAQvmhUPyYVl6OPJGY+c7f57CgSKgGyhGmRVAB0ncX5acQOkn5ml6gLC01FIQp0p+IiEQ8Q9XbS6/U7y7fQdJcQezm13pk1ejXRF5Bvn2Bq/tciYy63mVmDsLKzZ/HVzSZbtYG0dGp0UcAbgsFKJFdUjm0v5MIiSf5x1S+8KxsYBTgyAWSCw9YRucfX6rkK2PfKva/0aZ62jnZJ4FR1EY+21aJdAYmGJftYHWybIRkSrhPrk9Kt2xuCwVQfOSpekjAoy0bCkUZRM4Lf2SBmpR2kB5j7LqCZwSyl5mDF6jTeEK6SK3pdeb9a4KUqa8wCHVCaDfr5SIO9X+B9A9Pd/vmJDogpocM096rFAlNHvB/4Zpp9uzLNVyYWeQvDB2bku78kDeHYehLKuVHRxw7e4eZunJAVvuAdBiE7PXy9tpjs/lfb+eNJnxCFirt5CyrbSFnYKeOtFK0ZYoE
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|25010399006|41001999006|23021999003|51005399006|261223233016899003|8060799015|5072599009|15080799012|24021099003|6090799003|19110799012|55001999006|22091999003|25031999004|24121999003|40105399003|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?Z1hqbmt2VWRuWUVPRm10ekI3T2tRYlc5SWE3T2x5M0h3SE9DVzc4Z0owNndV?=
 =?utf-8?B?eXpyZFhGWTExU2dxazFzRis1YlRPYmx2K3UxZTJTMCtwRmxhRGRqZFZ3bU02?=
 =?utf-8?B?Tm1Iam1kR0RpOFRFUHJZYzhjejQvRi82V3FPQzUxS2JURENZclhoOTcyKzJh?=
 =?utf-8?B?dkh4aGtlUUtyOWJHVDdTeHVqd28rc0JUZlpaWm9JNDR1M1RYbnJjK1JyV0FP?=
 =?utf-8?B?UW84bkFqQ296am9LRHNWWjZUN1ZkbWsremVzdGIzUWs1UC9xTHIxdkNuL0NH?=
 =?utf-8?B?K3AxT05DcC9sTUowV1RXK2hvV3JjSHFaOFQvbWJxdy9UZVJiYk5MaUY2Rnpt?=
 =?utf-8?B?RTFCVGxsZnAwSFN2MTBkWVc2WnQ4WEZOQ3pCMk1zTVNxb1VlVXk0RFRQUkx3?=
 =?utf-8?B?aHBJTk9VWm5KN3EzbC9HdEtQeHRBR2xKZXB6dWpFZEg3QmZGNmdZYWJPRmhw?=
 =?utf-8?B?WS9hdTQrYitac3ozOEJnSWczUlV1Z2NYZGZXekFpRE1ockNncmV3L0dKeEQ1?=
 =?utf-8?B?WWNZZmhvMk53MGorTkIzTlBINEpWMHc5bHNpWW94NmVpSUtyRmZDTDdRNXVT?=
 =?utf-8?B?UlBGYWUvUENPalpENzBGSTVOdW9NVU01Nm41SlQ2MUhuSS80SUJmcXNYNEdZ?=
 =?utf-8?B?UmFjZUpJRUljQ29nUnBqdkNlVU1MQllGRGJYMTE3NWxRUUY4U2puSHdEM1NL?=
 =?utf-8?B?dUh2eGJtYTRmTFFtL1BXclNSVlNRSzVpYUYvQ2xtZWlNeGtleUtlbDVtd0Fq?=
 =?utf-8?B?djFmUkNUemd0aUJHMDE3U0tYQzJqbTJwSlRTaitIdUFwNFY4SGZVT2haSnpE?=
 =?utf-8?B?ZDNLRHZMWEtmdEdyOXEvTGRhdnl3ekxmZVMyTTVWZVlHUmxqN3BxWGZhQXJC?=
 =?utf-8?B?a242M1ZDUlh6MkpLNnM1bC9RRWJpMkx1cmNxWThIWGpxdkpueC91aHpuSkRP?=
 =?utf-8?B?dk9wN01TOEhqclhWTmltbnIrcVBqaXk5SEs3cTQ4ZlQ4OG1QRmFCKzVNajdQ?=
 =?utf-8?B?WUxGc3B4OVpndjdLcHhrTDRQUER5dzJwQ0NuY2RxY3plUjN5cFRHamU1aTFm?=
 =?utf-8?B?dXpmTXhNQU1xWGRCQTF2d3ozaGdhaHMrWHJEZHoyMUhndUFIOXBWRitQTE4w?=
 =?utf-8?B?ZVBySkl0emhtWmxVSXFkRXM3cXBnaTRxcEh6SnRFRHl1LzBJQ3JaMUJ5VWx1?=
 =?utf-8?B?U1hsa2JMdkVLbkhlSm1TRTBzTG5uNjl5a1lGVzFZakJidW9ZQ0VGbWUxTklE?=
 =?utf-8?B?Tmh6QUU5VkhqMTVvSHFrV04vQnNCM3kxU2RWZGx3NGlObHUvMHFNblYxcXZz?=
 =?utf-8?B?OHJtdnRLNHZHdm9vVHEvSjRXUk0zT0FXcDlSeXdUZWFLUm5oY3kyR2V3RUxQ?=
 =?utf-8?B?ZFRMQ2lMTGdHODJuMTRDejlLeWs3eitaV1VoMGVjZEpUUHRsdGdGc0JMM3ZC?=
 =?utf-8?B?ZXVNdktzT05vRDFKakVCcUhWRy9jY29HSDRzZTczUDNKaFlQSnlwUDJXeUN1?=
 =?utf-8?B?V0o3a3M2NzdQbzZETTZkN3NSZFVLT0FYR2RidDNFNEFUbVEzbGwrblRKVTY0?=
 =?utf-8?B?MFo1QT09?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eVRjdkhyb2syamxGL3l0K1crZXpRWG9wZUNCb0RGT1laU1ZoMVFXUWQrNnIw?=
 =?utf-8?B?Z2FOc016MVk0dERDRFZ3cE1McFpvVVpLZWJJU1d1VzJWa1A4NlhHSnVwR0VP?=
 =?utf-8?B?cjFnbXpjVHVpWVRNL2o1NG56T1V5QWNiczhRNnh1VEdYVlVVK0lvdmJ3bC9k?=
 =?utf-8?B?RVRzRXFLLzNONGdFSEtkcXZPWUN5ZkljWUJuQ1VERUkrbUxPVUw0VEF4cHdj?=
 =?utf-8?B?QTIyWVVEZ0FEWThqUmlnakt6WE5YbjdYNklyOUJFbk56SmVIZjFoTmJpV3hH?=
 =?utf-8?B?aXQzYUZSNFNoYWxwSTUxbmJUR0RKa1VNS1NZckJTZDZaM2RBV280UTFsRDdH?=
 =?utf-8?B?TFJScTNTd01TdmlBNHp0YndPSzl6YWJPVnY5YU5YQi9sbFZOUklpU1ZBWGVw?=
 =?utf-8?B?OVhldktXUE5nanUrNjRsRXZHZTlMaXRuVzBNS0F2TjRUSENFLy8venl3c1cx?=
 =?utf-8?B?ZVpQUDFsd1A5QXAzbWp6d1JhUnQyZ1duMjdOSXp5QlBPUmp5U3Q1RnJyb2h2?=
 =?utf-8?B?K2dXMnoxZGRwbGY1NHg2WDBOemVTcG83Z1N6dFdkVXJjQlBNQjk4QlJhVUFr?=
 =?utf-8?B?TW5TYmgvMEdQNmNGTDJGRXpNN0EyY2syQ0Fmc0dWekhjci80WUlwNGhWSXpk?=
 =?utf-8?B?VE80eCtxK0NsSGM0Wnh6NnkzVUlWK3FBeTRZZG5HWHIvcmZ6L0VPK1EwQWRv?=
 =?utf-8?B?T1JockF2NXU3Z3hucHM3TUtlRmNWQXpIM3B4QW1pZUpmMlZJN1NacmluUU40?=
 =?utf-8?B?YnlxR1pGTjNVK0p0aVk3TTN1K2J3RmkwMVpBSTc3blNZYXhxdnpEZGFCdWlK?=
 =?utf-8?B?T3JZWmVabitVeHZpdXFZNVpUMkZWZVc3QnJMUGdUSTROUi9qVmxmNkptdDJ2?=
 =?utf-8?B?QXkvMERtOHlKS20rc2dlekFWanFGS2RlZlVZZVpaNGJyRFhqSUlzdzZSVUxx?=
 =?utf-8?B?K3N0UVFVZnduTE9tYzY4Um8wMU1KZzhzcEdzRjNFdEhXdWg4OXhXclZmS2VI?=
 =?utf-8?B?Yi9ST3VKcDdPb1k3NmNlNlA0UHUzYkEzVWtkSXJoeTFGR2paU0NGYVRJQndt?=
 =?utf-8?B?VmZDdm53K1hQU092Nnc1enJSYVRUNUNuSFNOSHJsa3NXdjNUZzZtZE1hTE51?=
 =?utf-8?B?ZjRSNXI5WDVOTGJnL0x5Q3hNaFhhZ1NkWUVlTklkaThPTE1Wek1EUVZWK2tn?=
 =?utf-8?B?bForQ0pUY1ZIeXRrb2o5V0F1MWFaWXZ0K3dyTjhlQWxuUGxhM3Z6VmxaKzQz?=
 =?utf-8?B?UGNrZXJtdG5SODBKNDRSd3cyd3ZRMTVSaHpYekNJN1hSRjZFZUwyUkRkMWQ1?=
 =?utf-8?B?Q1hSQ3d6MndhWC93aThQRzBCNHVxZkR5YTJ3azc2Y3JLbVZYQmhtNUFRQTRO?=
 =?utf-8?B?VHJLa1ErSzk1Y2lLWmR3RHp4RFN5WWoxQWxIcFBCbzhxNFFnRVBhY3FScUhu?=
 =?utf-8?B?d1hiOGtFeXdKWmpXK0szc1lqb2hwdXJiWitmejBHcVNCcWt5dXVnYlJIQWYv?=
 =?utf-8?B?QlRxdlRVVXBMMEpWdFNHL2Q5UjZhUnJoK0s0WE9GeE1ydlgxOE9TMVIxSTJQ?=
 =?utf-8?B?MVA4VkFDWnBuUWdmdHhxZWNtSzBjeWlDQmlrSk5PeWJTaWFRWktYaVNBbk1Q?=
 =?utf-8?B?SDVOck5sN2dFN3FTY3lQUitGSndDNXZUenNTRHowU2R2TlIxa1Y5Q2piQkc0?=
 =?utf-8?B?bk04U015Nmw5bEdBTHNvbDdHWERNZDRZWDF2d0dicUU3ampycjlDckwvdEM0?=
 =?utf-8?B?WFpJTjFNanVxb1dvOG5sbk9hQ014SUgrMGRPQnFuTFpqcmVQNmJ6WE5TQ1RR?=
 =?utf-8?B?bVJiK1ROT0FjMzJ2SlNnRExLR0FjNEtialFlQmxwcG1uZllRclQ3a3cvTEdm?=
 =?utf-8?B?V29TeGhhc1pEbGFnM21XVmt0R1BuNUpHdEZZNHlLMmo1M2pMbXE4aUdOQ3NI?=
 =?utf-8?Q?jDNJtDBUJqC5UY6xgvjU8KB6zCKWvh2/?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c239581-925c-4d46-f54e-08df62667345
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 09:07:07.2656
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB17101

> Commit a63dd8fd1379 ("fs/9p: Don't open remote file with APPEND mode when
> writeback cache is used") only handles O_WRONLY. If a file is opened with
> O_RDWR | O_APPEND, for example by fopen("a+"), APPEND is still passed to
> the server.
>
> This corrupts files with QEMU as the server. QEMU opens the file with
> O_APPEND, and pwrite() on such a file ignores the offset on Linux, so
> writeback of a cached page goes to the end of the file instead of where
> the page belongs. With cache=3Dmmap, on a new file:
>
>   write "one\n", fsync, write "two\n", fsync
>
>   expected: one\ntwo\n
>   got:      one\none\ntwo\n
>
> Drop APPEND for O_RDWR too. If the server refuses that open,
> v9fs_file_open() retries with the original flags, same as for O_WRONLY.
>
> Fixes: 4eb3117888a9 ("fs/9p: Rework cache modes and add new options to Do=
cumentation")

Thanks sashiko bot, this fixes are wrong

So, Dominique, what do you think?

Is this worth fixing, and does dropping APPEND for O_RDWR too look ok to yo=
u?

If this approach is ok, I will post polished v2

> Cc: stable@vger.kernel.org
> Signed-off-by: Jiaming Fan <fan.jiaming@hotmail.com>
> ---
> I ran into this by chance while working on mini-vmm, a small VMM I am
> writing as a learning project.
>
> Tested with QEMU 11.2.0 on mainline a79543c10b20 plus this patch, with
> cache=3Dnone, mmap and loose. The fs/9p files touched here are the same i=
n
> 9p-next.
>
>  fs/9p/vfs_file.c       | 5 +++--
>  fs/9p/vfs_inode.c      | 5 +++--
>  fs/9p/vfs_inode_dotl.c | 5 +++--
>  3 files changed, 9 insertions(+), 6 deletions(-)
>
> diff --git a/fs/9p/vfs_file.c b/fs/9p/vfs_file.c
> index a983ef866713..bf660ee574e8 100644
> --- a/fs/9p/vfs_file.c
> +++ b/fs/9p/vfs_file.c
> @@ -61,10 +61,11 @@ int v9fs_file_open(struct inode *inode, struct file *=
file)
>  		if (IS_ERR(fid))
>  			return PTR_ERR(fid);
>=20
> -		if ((v9ses->cache & CACHE_WRITEBACK) && (omode & P9_OWRITE)) {
> +		if ((v9ses->cache & CACHE_WRITEBACK) &&
> +		    (omode & (P9_OWRITE | P9_ORDWR))) {
>  			int writeback_omode =3D (omode & ~(P9_OWRITE | o_append)) | P9_ORDWR;
>=20
> -			p9_debug(P9_DEBUG_CACHE, "write-only file with writeback enabled, try=
 opening O_RDWR\n");
> +			p9_debug(P9_DEBUG_CACHE, "writeback enabled, try opening O_RDWR witho=
ut append\n");
>=20
>  			err =3D p9_client_open(fid, writeback_omode);
>  			if (err < 0) {
> diff --git a/fs/9p/vfs_inode.c b/fs/9p/vfs_inode.c
> index 73776416902c..381ef8b520b4 100644
> --- a/fs/9p/vfs_inode.c
> +++ b/fs/9p/vfs_inode.c
> @@ -798,10 +798,11 @@ v9fs_vfs_atomic_open(struct inode *dir, struct dent=
ry *dentry,
>  	perm =3D unixmode2p9mode(v9ses, mode);
>  	p9_omode =3D v9fs_uflags2omode(flags, v9fs_proto_dotu(v9ses));
>=20
> -	if ((v9ses->cache & CACHE_WRITEBACK) && (p9_omode & P9_OWRITE)) {
> +	if ((v9ses->cache & CACHE_WRITEBACK) &&
> +	    (p9_omode & (P9_OWRITE | P9_ORDWR))) {
>  		p9_omode =3D (p9_omode & ~(P9_OWRITE | P9_OAPPEND)) | P9_ORDWR;
>  		p9_debug(P9_DEBUG_CACHE,
> -			"write-only file with writeback enabled, creating w/ O_RDWR\n");
> +			"writeback enabled, creating w/ O_RDWR without append\n");
>  	}
>  	fid =3D v9fs_create(v9ses, dir, dentry, NULL, perm, p9_omode);
>  	if (IS_ERR(fid))
> diff --git a/fs/9p/vfs_inode_dotl.c b/fs/9p/vfs_inode_dotl.c
> index b224a0893177..961ab443bfa9 100644
> --- a/fs/9p/vfs_inode_dotl.c
> +++ b/fs/9p/vfs_inode_dotl.c
> @@ -280,10 +280,11 @@ v9fs_vfs_atomic_open_dotl(struct inode *dir, struct=
 dentry *dentry,
>  		goto out;
>  	}
>=20
> -	if ((v9ses->cache & CACHE_WRITEBACK) && (p9_omode & P9_OWRITE)) {
> +	if ((v9ses->cache & CACHE_WRITEBACK) &&
> +	    (p9_omode & (P9_OWRITE | P9_ORDWR))) {
>  		p9_omode =3D (p9_omode & ~(P9_OWRITE | P9_DOTL_APPEND)) | P9_ORDWR;
>  		p9_debug(P9_DEBUG_CACHE,
> -			"write-only file with writeback enabled, creating w/ O_RDWR\n");
> +			"writeback enabled, creating w/ O_RDWR without append\n");
>  	}
>  	err =3D p9_client_create_dotl(ofid, name, p9_omode, mode, gid, &qid);
>  	if (err < 0) {
>
> base-commit: 45cf2b26cf260ce66b89c390245579527ae60782
> --
> 2.56.1
>
>
>
