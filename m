Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798178422;
	b=A0h4L3v97HAfitPQ+R5XjsvYtAaEMOzTyrbSth65zAFBd12nspsNdSu0xvL3S1UHpkmm
	 TUEbjO2+wvz5mDbTExWtnxKxC35R+d1fQbpBAnD6Hly25gDUUw0gN9rcJEhbz1emR1+6m
	 BTXv+AVVy7VqZVQTJaLpnxA4hJnzAAWzoQ6zkDBh3BEcsmER/YgCYpJq1NXR00ALcVKOY
	 dD6zTMNBs8OxM+wgSjYHGxXjXg0JIBBOL7gVP3i87G8qBoXx+/QLA0VS/sg7uR3GanSzZ
	 /Ck9W9bJJJOtzKQ5eelYoaQTAUAlv7RCkwht2yPEoZtOs9E2aLVO/M10Bydi0L6+m1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178422;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:
	 Message-ID:To:Cc:Date:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=LsU5enelYrECFpvPQ7gl+aDMZ+NZKU4ZqRJQDtG8Ayc=;
	b=mZXmgaKE8F3AElaB1GJYaThlG88wkQmdjPzUfWTgJhoSVlrwoc4RuqqW4qgRV1lJPIiN
	 RLafyN/VSHSKa0KmL+ikwXu5V36CYUPU6bxe/iNQcriWmKhVFrJchzQ0KOQDENm9tOU1r
	 aag24vrrBRaYg8qCY5NCF4rZTmpdKAqv/2Z7gR3mF4xen+2ULMlQ/h0HDayx5jdQIFfbv
	 L6QnEvxYTeIQbEoXlzsdLYNKCjbfrIsrQ4Dg3ZEMkFO0Cy9NHO1WIDOHg6+6Gnq8Lqt2a
	 u8Xjn3stjywLtGgIh/xcpoZrUZUOUpOAO7+2r/cEHW6IxHMpVv6r8GUrykrRY/ubFeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b="K6ai4A/0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.2
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010002.outbound.protection.outlook.com [52.103.43.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15312606A320
	for <v9fs@lists.linux.dev>; Fri, 25 Dec 2026 06:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15312606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=K6ai4A/0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=osxMtWKk6dfOiPK064cUckgJnxo15JQS2RC1F6Ql+Xh4/sZU28Vw9lj4UxFWimp6XGs4/k8PuOu/HcmD92bWwjLEOCVFQzeckB5xC30Se9wQRMDXAPvBNJNfFv2FwmqueOgy7/O/hYnquqqBH+Aq3//Y+xz9x+Mh4cl9hw65xErgMfwoZ5NfMdhoVKDfJnmjjriTOd7eysn9AcTG4Kt7NItIt4Lfhrt8E8Ha/niZYL8Jh44qm4C5lMhvw6lTtCKM9Y+BpFpoXTgmVek8XcldS4CalMNME4JlNd5WrIVxh8zZfDJ7v/rP8pWx9Z+gMevXdxMCWpLxM/Dsj5I002vPow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LsU5enelYrECFpvPQ7gl+aDMZ+NZKU4ZqRJQDtG8Ayc=;
 b=HF/nwFGVY+WzF4pAZ6tqrG3LHkUe67uJgFtTnhZ4cIQEJmyvYEBV+g9MX7kuMgcAn3jDVKJ7KCn11WT76sBVY28UlcAbBm7pphNG2ECdH6d0NjI6pT2riri37yY7WUSazAJ3qqheabP6Ug6j/U3ulLDNEQhCi8xjYlJJUbx7iIIci6BvIWaz7ehgPM3/dn/vYUyL+zej1iIMRkrlNyxaKEsn37YPI9yh5kFP/b1Ds90eozzV3eCJPCKPMGZqpPyyHwqX5PF4+5tsAxM+t7C2o4kQZuhQb3gkM4dIQXtprYvImXXegNjhji0/mIBD6SbZv+fVe0dmN8JAyi/vAVCHmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LsU5enelYrECFpvPQ7gl+aDMZ+NZKU4ZqRJQDtG8Ayc=;
 b=K6ai4A/0FQmgMfUB89bGMUeSOwXzWbZbves2fXDQkzN63j12IpsVEKjEkyjerKSj5UCKiVwbGHxCovr2tfO5DTlYTcqW/gmj3OzQ/TcqaFRoGTBqsRGEiwa6qFerXzue96TA/6hmMLjKGb6VR59jC7cM1c4Ljf7QXCRt5D0+qUBQrKHnYAKzwM60gO3ZvPOBh7p4r68qRfEBWCw+VWAPT9H8OBEuw6im9HP0hMUuHXlAeOemGboS7nQ9gErypPi4x4uPkKjn1+I6dLP3j7OKjs6HEiE1WwmW/gaHGaJZI5HxV2fEVuxDOLqKs2g8lWXZiOOPdaypR3DbJMfj35lF9w==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TY7PR01MB17204.jpnprd01.prod.outlook.com (2603:1096:405:32a::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 06:00:17 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0755.011; Fri, 25 Dec 2026
 06:00:17 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: [PATCH] fs/9p: Also drop APPEND for O_RDWR opens when writeback cache
	 is used
Message-ID:
 <OS3PR01MB1025110F9268C45CC05DCF0DAE725A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Dominique Martinet" <asmadeus@codewreck.org>, 
	"Eric Van Hensbergen" <ericvh@kernel.org>, 
	"Latchesar Ionkov" <lucho@ionkov.net>
Cc: "Christian Schoenebeck" <linux_oss@crudebyte.com>, 
	"Tingmao Wang" <m@maowtm.org>, <v9fs@lists.linux.dev>, 
	<linux-kernel@vger.kernel.org>
Date: Fri, 25 Dec 2026 06:00:10 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: SEYPR03CA0025.apcprd03.prod.outlook.com
 (2603:1096:101:163::19) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <1f8e85a7-564f-4626-8313-2d2b2772b8cb@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TY7PR01MB17204:EE_
X-MS-Office365-Filtering-Correlation-Id: 09aad840-18a2-462c-f0f3-08df624c59aa
X-MS-Exchange-SLBlob-MailProps:
	AlkLxVwsndm0VyxXF8Qt58maZsxVls0acZkymznUQ9xEDJkKI+HVI4dZNV3ShYauHXnG6yqBtzlfF6CCYq41JFkWs8lxG7ghOF6gdfw2Sj1e9UPPTXCL2/BJoEzagvXIg63OsTCOdgvRZtTvvtXiCPDr/1yAsbSNFCgygAYc/lwGwgpq/IkDDs4Nll+l6TPXhWhR35aVptXhVurVUujFpBGv5+ykwhC4pX91fKmbaPklcrrNbYmhcdGERXT6Fpvfr4Jw/Wr7MrDqsHhZ3l/MJXL4C2N9ESf/6nsvUydxTXdqSbKqDwEWzmhv77II75Q3MRTtC6LBnznkk73uAxLhnhmr//tkw+GlKRbypTVDbwzcXzbk0sOKJVdPYXCqTfsEp0Fcps885wDMnB8T45t9np2rkbZjLC8G4W1z7lzDNmvTCP4QjR/D6hqSKBE8JS7PouU3lKioheWghKqYQFvtxtRPVP+/p6ncvUkksT5H6tYiqIo74+VUx1m1KlVMs58+Rti0j6priu527oY7r7PXs9p17JgprtFSFGYK+wxb8O+t08T7s1jM34UK6y9+6eZrq+T5WRoEXLWFUMijxOIgwkyDGVS/CvQsQdiQke7RtC1jOjwHTFagZr60M9KEbGQc3Lr+uPniISVH1Jr0m6/zo9zWKZABiMRNSFJ5pyGxJHG20UmjsaRm8kpOePAu1n+7G1b0XP31PUlPwI+0pAaHRx+OTu0I4Me4OdPxYEpMEJ+6s0cs7KvdIWYSL2Wcnb8szEoeKmWBmfVHByaUaIgeS/BwLM3ydrnU
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|41001999006|5062599005|25010399006|4140399003|23021999003|24021099003|6090799003|261223233016899003|5072599009|55001999006|15080799012|22091999003|25031999004|24121999003|51005399006|19110799012|8060799015|3412199025|440099028|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?TUtVMGs3UW1ZRmVEeUdQZXVDQW1SYmR0aUdnQzRnZTZVb2Nobzk4V3F0NHc2?=
 =?utf-8?B?WlNQbW5kWEZYTUZmVXo2NU80d2pNaHZhRVdjcGx0UDVuYVZ4cGFRU3FHODZu?=
 =?utf-8?B?M1dydlgvbGNMdTFRVzlxbXFpejNwYXNVbHo3cWlTcHRaVVV2ZnBqbDRpY0RP?=
 =?utf-8?B?S3Z3MW1GcDlVeU40YWNYWXJQaFRYMTJJVkhLMFcxWGcvQU5Jbk13bWFFSUw5?=
 =?utf-8?B?dU1zOEVucmR3UXI5U3dKWEhiTkdzaVJvcnUvbGxkUDFxdkJkQ2NPUG9ROTZ6?=
 =?utf-8?B?d2c4UldQOHRRZzB1RHdIUm9SaVRHTUJ5VDY3ZFBldjJicnlMV29Rem5nNVVv?=
 =?utf-8?B?WCtqMVdyM0gvbmdsNGRVb3BCUm5ULzhuWmUyeFFMdldDbXh2SEQvekJYYWFu?=
 =?utf-8?B?dkNhL21KR1ZzazlwU2hxRnhWUlhVVkVRU21TS1hwN25hVUZTa1RDa0tXM2JN?=
 =?utf-8?B?eE1BK1hCZUc3THFOYnVZMVZGSGlwbFpUZExtWUJadXVxNzhramlTY012d3VP?=
 =?utf-8?B?bTdTNDVGbWl3aDQzcDF4U05jOUI1dGJ6SXN5NEVUQVJjdHdpT1Q4a04yT0Np?=
 =?utf-8?B?L0dqK1dXbitka2UwVjdBeGxONGwvbFBTbGlTUVNHd00wb3hKMnlsVFlvSmYy?=
 =?utf-8?B?S25pU2tiZHVTZUJrSkIxTnRXRmRZZE1lend3WTNHdU5UdzlWb05yTFJTT2pJ?=
 =?utf-8?B?UHRPYjBxY0x5Y0tIaDgwQTVRbm5TWmxieWxYNGNiUnNmYmhHcDI0dXNaQ1Zy?=
 =?utf-8?B?dTlvb0RWdHN5bjVNenYxNi9ac2FXcS9aWWp1N3B1Q1hqWDFJa2NkQm0wQXFu?=
 =?utf-8?B?ak5sbGpUSWdZQW1RWWptdXpzR25mdER0M3JRamRyaVhqRGNtb1lPZTF5Y1l2?=
 =?utf-8?B?MDRUM0JBdnBJZzRndWt6bk1PdVFpSzVQby9XYitsUFBQejU4aVJ1bnYvT0Jr?=
 =?utf-8?B?SVdyY2xUL0NPeGRldnFNejhWQjdnZ3FoOERLRkRuLzNjYmtTaU0wSW5MSmoz?=
 =?utf-8?B?d1dLLzRkbzFLd2FSOUZEYy9qeUlyMyt6Ykl6VkRJczlzWmhFQXVINUwweVdY?=
 =?utf-8?B?WlFGeHVmd0NGdGoreEYwaW1rWU0vU2xUd01xME1QcUtkR2ZOTGFRZTVUVDRa?=
 =?utf-8?B?M3FURUh1QzQ5aWpPZTVyTHZzSGNjbXd3R0lXUnZWRlVxM2tsQVJCbk5OUHJZ?=
 =?utf-8?B?eE8zbXVwcUs4TGRyanoxaWdjdjk4ZVlVTjMyckJmUkc3Z2RxMTVOZThGRWtG?=
 =?utf-8?B?RUFlU2Izb3k0TW8rTm1xTDZqWUpucHdkTWNRT3cxZDk4MnkrSVczVUdUUjFB?=
 =?utf-8?B?VzAzakRQS1dVNnM4QnJLU0oxZnI0RDBRcnMzb1pLdG00QVYwSzJQdTNCa3Nz?=
 =?utf-8?B?cmlGNzQ1ZjRhdXQyVVZLMi9zQTJNbmtWaDRwbURVcWhCeG5SMTJFdUIyaDZj?=
 =?utf-8?B?TlppSDBucEthU3JxVXUxb3A4UjNGRWdSZVFubkRxQXZSbUwwNDgzT2s3Yklj?=
 =?utf-8?B?OHJJQjRWZnQ4UUgxdjNGblBjR0wxdi9jeWY4cE93Q3JmWTJLOVp3b0RhYUM5?=
 =?utf-8?B?YzMrQT09?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bGc2aXpSMEdJV0NwYlRYRWpoaXBpWWd2ZWExbEtzNFJBNTJIUVY0SU5FOHBW?=
 =?utf-8?B?TjJYN1cvVUtlSCs1bEpDTWQ0UVJPL3NZZFkzUGVGZnhlRWxISi9pVW4wSXVn?=
 =?utf-8?B?Njc5L0FJSVlMTXorTHpGYm5VNkNoaEoyckpZTndoRU43TS9wTXNYR043WjV2?=
 =?utf-8?B?eWlPTlpUYTBCUFltUVVIZ0xHYUo1QVp6MUREalNPanI1b1BpVTBuS2dkd2Q3?=
 =?utf-8?B?ejZHOHNjWTlqL0lNZlkrNGl2dThhWXVZV210d0JSL1BONmZvZUdGUmpTcHRn?=
 =?utf-8?B?YVlMSTV6eUZqaDZkM1NQV3lzU3g4a3lKbEM5YXlFOTlhd2R2TDBJcU5saTBa?=
 =?utf-8?B?UnNUNDdzMXJaT3dzMlZuSjNDOWxwM2tDZHB4ZC9idWFNc3RWR0lML0VuWXhr?=
 =?utf-8?B?dlFmd3ZaS1oxdVFXb2dCU2tqbjA4Rk9paEtCS0NRK1JWWnpXWlA1WktjUFJw?=
 =?utf-8?B?SFlmM1grL3dNNWRiQzVyNThpamZTc0pjdy9kYjE3SzJPRVZhNXhBRzhWWjY3?=
 =?utf-8?B?eFAzRWVEZzhDYWlZdjViQVg4NHhldC9WTUZQdTNUUUp3SFdQRE9KSFM3UEpr?=
 =?utf-8?B?cFl0QXhWTFJ6RDJtcHYvWlBRWVZqRE9aQnIzenMrK1p5SlRLMzY4bC9rck5D?=
 =?utf-8?B?V1BnOExRWXpHZ0tycFBueHpKZUhFa3BYRU5hTlRjSktJUi84TDRHbGZtNTVn?=
 =?utf-8?B?TXY1WTNzUFB0Q2xmSG1hR3lyMXcwaVNrTnpzT09rVzVDbS9zdDNGYmRlYk93?=
 =?utf-8?B?UjVId3ZxUEJBOGJuRm9JK0RqVmdiWjE4NG1icDVHeWprWi9LNS9abkoyVE1p?=
 =?utf-8?B?NFVOczhKUUFhelJ1a3c1a2hlcTBzK1BSUWtpWkFEMnFHWnVVUTVOTkpFTEFN?=
 =?utf-8?B?T3J4OVV6T0ZaM3k4c20xaTZBbVVXWDVqVnQxcVZielpKcUdQVFIzK01oZzlj?=
 =?utf-8?B?aSt1L2Y2d1E3MERCSlBhcEo3Nm5yVkJvMWRhTTNGcTdYaW9SY1BmMVROZXFy?=
 =?utf-8?B?T1djWktHMWtoR2xKWG1kOGtZa1hJZERwOG1NNTZOaWRRU2p1eE9DMGk1cVlR?=
 =?utf-8?B?OEQ4am9hVkhSOGlFRjJXSmZIRE5IcGExL09qNDMrUjBnRU5FMStHdzFtbFhT?=
 =?utf-8?B?YXpZeTQva2xxYkM0WEVVbjF6WWdYaW1xcG1OdmtkNUhxdkx2LzRPaExMM2VI?=
 =?utf-8?B?cHJ0ejNLTmx4UzlhZTBGakF1c2Q2MnVNWFhSMzZlSmh2bjhTVjFBdW9nbUFp?=
 =?utf-8?B?Z0xxd2RPRk5nelVXaW9saXZlbzVuTlpnVjFkNkt1TUc2UTg2c3dOTzY3MXFD?=
 =?utf-8?B?VUljeWhNQXBMdUhRR1VUNHBvREVwYlJ0Y0ViVWRyQUFVM1kzdWNybFlkM3dR?=
 =?utf-8?B?SSs2cnBYRWRkTlZGbkwwdU5kKzJYanpvUXlCM084ZjNxYi8rWWVZUjVhN3pK?=
 =?utf-8?B?WVA1NDNwS2ltbEtMUkNEdXRjNk1mNkN6VjhmL0NJbkluKzJvTzFCdlRyS3NZ?=
 =?utf-8?B?Z0lxK2YrUTh1djQ2ZWI2OGpmbnFSOXdncDBOYjFyNVpJVFBKRVZpV1JUTHVV?=
 =?utf-8?B?Ump4d05yc0VmWis3dHpmVHByS0JZWDZpU0FRKzNVSWtpL0tVSVZsSW4vVzVW?=
 =?utf-8?B?N1J1RkJxRU5oUDdod3dpYWdqZm5QVEk4T3MyYnMrOE9yb2l4VzQ1OG84NTRy?=
 =?utf-8?B?U3BOd09EbnlKcVpiTlpOWkR4T2w4bXlGczloM3lObWg0WGh3cFoxaDFtLzg1?=
 =?utf-8?B?NFRjYWp0NVJ1eUFoYUZpeTBtMmJwOEhoakZOSG1zakhNZUlXa1FtZFB0RS93?=
 =?utf-8?B?d01iR1N2YXZLQU4xb3hZeHgxa09vYXZZMUUxRXI5RFNaZmo1MXRoQVduSzJR?=
 =?utf-8?B?UXkrMnpncGIrcFc4OFdYb2laQXV6eUx1Skd0N3RiL2NKNUNwVFZjT0ZTVFd0?=
 =?utf-8?Q?ExmWKUhS/Bu6GXblJR/salfNGyLNgIwe?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 09aad840-18a2-462c-f0f3-08df624c59aa
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 06:00:17.3395
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7PR01MB17204

Commit a63dd8fd1379 ("fs/9p: Don't open remote file with APPEND mode when
writeback cache is used") only handles O_WRONLY. If a file is opened with
O_RDWR | O_APPEND, for example by fopen("a+"), APPEND is still passed to
the server.

This corrupts files with QEMU as the server. QEMU opens the file with
O_APPEND, and pwrite() on such a file ignores the offset on Linux, so
writeback of a cached page goes to the end of the file instead of where
the page belongs. With cache=3Dmmap, on a new file:

  write "one\n", fsync, write "two\n", fsync

  expected: one\ntwo\n
  got:      one\none\ntwo\n

Drop APPEND for O_RDWR too. If the server refuses that open,
v9fs_file_open() retries with the original flags, same as for O_WRONLY.

Fixes: 4eb3117888a9 ("fs/9p: Rework cache modes and add new options to Docu=
mentation")
Cc: stable@vger.kernel.org
Signed-off-by: Jiaming Fan <fan.jiaming@hotmail.com>
---
I ran into this by chance while working on mini-vmm, a small VMM I am
writing as a learning project.

Tested with QEMU 11.2.0 on mainline a79543c10b20 plus this patch, with
cache=3Dnone, mmap and loose. The fs/9p files touched here are the same in
9p-next.

 fs/9p/vfs_file.c       | 5 +++--
 fs/9p/vfs_inode.c      | 5 +++--
 fs/9p/vfs_inode_dotl.c | 5 +++--
 3 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/fs/9p/vfs_file.c b/fs/9p/vfs_file.c
index a983ef866713..bf660ee574e8 100644
--- a/fs/9p/vfs_file.c
+++ b/fs/9p/vfs_file.c
@@ -61,10 +61,11 @@ int v9fs_file_open(struct inode *inode, struct file *fi=
le)
 		if (IS_ERR(fid))
 			return PTR_ERR(fid);
=20
-		if ((v9ses->cache & CACHE_WRITEBACK) && (omode & P9_OWRITE)) {
+		if ((v9ses->cache & CACHE_WRITEBACK) &&
+		    (omode & (P9_OWRITE | P9_ORDWR))) {
 			int writeback_omode =3D (omode & ~(P9_OWRITE | o_append)) | P9_ORDWR;
=20
-			p9_debug(P9_DEBUG_CACHE, "write-only file with writeback enabled, try o=
pening O_RDWR\n");
+			p9_debug(P9_DEBUG_CACHE, "writeback enabled, try opening O_RDWR without=
 append\n");
=20
 			err =3D p9_client_open(fid, writeback_omode);
 			if (err < 0) {
diff --git a/fs/9p/vfs_inode.c b/fs/9p/vfs_inode.c
index 73776416902c..381ef8b520b4 100644
--- a/fs/9p/vfs_inode.c
+++ b/fs/9p/vfs_inode.c
@@ -798,10 +798,11 @@ v9fs_vfs_atomic_open(struct inode *dir, struct dentry=
 *dentry,
 	perm =3D unixmode2p9mode(v9ses, mode);
 	p9_omode =3D v9fs_uflags2omode(flags, v9fs_proto_dotu(v9ses));
=20
-	if ((v9ses->cache & CACHE_WRITEBACK) && (p9_omode & P9_OWRITE)) {
+	if ((v9ses->cache & CACHE_WRITEBACK) &&
+	    (p9_omode & (P9_OWRITE | P9_ORDWR))) {
 		p9_omode =3D (p9_omode & ~(P9_OWRITE | P9_OAPPEND)) | P9_ORDWR;
 		p9_debug(P9_DEBUG_CACHE,
-			"write-only file with writeback enabled, creating w/ O_RDWR\n");
+			"writeback enabled, creating w/ O_RDWR without append\n");
 	}
 	fid =3D v9fs_create(v9ses, dir, dentry, NULL, perm, p9_omode);
 	if (IS_ERR(fid))
diff --git a/fs/9p/vfs_inode_dotl.c b/fs/9p/vfs_inode_dotl.c
index b224a0893177..961ab443bfa9 100644
--- a/fs/9p/vfs_inode_dotl.c
+++ b/fs/9p/vfs_inode_dotl.c
@@ -280,10 +280,11 @@ v9fs_vfs_atomic_open_dotl(struct inode *dir, struct d=
entry *dentry,
 		goto out;
 	}
=20
-	if ((v9ses->cache & CACHE_WRITEBACK) && (p9_omode & P9_OWRITE)) {
+	if ((v9ses->cache & CACHE_WRITEBACK) &&
+	    (p9_omode & (P9_OWRITE | P9_ORDWR))) {
 		p9_omode =3D (p9_omode & ~(P9_OWRITE | P9_DOTL_APPEND)) | P9_ORDWR;
 		p9_debug(P9_DEBUG_CACHE,
-			"write-only file with writeback enabled, creating w/ O_RDWR\n");
+			"writeback enabled, creating w/ O_RDWR without append\n");
 	}
 	err =3D p9_client_create_dotl(ofid, name, p9_omode, mode, gid, &qid);
 	if (err < 0) {

base-commit: 45cf2b26cf260ce66b89c390245579527ae60782
--=20
2.56.1


