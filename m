Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 464A6606A31C
	for <linux-amlogic@archiver.kernel.org>; Mon, 30 Nov 2026 02:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ciYZKVXF;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=Bk9R1MJ6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2fnllBrstQmR/zEoBy99KA7uF/kYdBLx01UyJ/xLSf0=; b=ciYZKVXFLGTTvl6Dr1FsLf6Hr2
	1ZoSt0qoxRa9A9g1JSVcbeSZgxlyovdGC+7mILwWGFK+SjXz0QxB9a4+1ppTPO7G/nPZoLP/BV/KT
	/jTJziOkE85Or59h/QNzTHzEXhpsLeV2ROv2VDsr/0AYPbU94jbmNsmOYcc4ZNXD8gs5elX+dmSNL
	REd0KonTz8sqh0TyEU6NE0a5yd0EQ+y5J6N28UCxE5/lKBmsBqnUbCytF9yqJgmzmBbDn3/twzlEm
	G1+v7wCg1qsMPxfyLZe6mOua6FWcId6NNlQITISpXpM5gNqqEihPvqCPyzt+VPNkGE4C8nXt/agh6
	2ztfpyNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqgy-00000002sOT-0I1l;
	Mon, 30 Nov 2026 02:00:32 +0000
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqgv-00000002sNd-1Jo6;
	Mon, 30 Nov 2026 02:00:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jyO8MZHq5qBskusBbwMsv8LMG89mAvOTGGK8Oplih25ncHeA+9liN3sEKAWgZ3tb2xG/coHer0fdvtBLXmwjNVPzC3dGjlghMqLWLWd/5XlRNAr8bUdnQ9mekfdxp2U32C8QIsSPcJqeNucfz5mVaClV3BLUfbtQah/Zh89VnUIsYa0iSiouQodUYhv4vvzIK0bANtSf5GkorPaUmf24TwqqIQP8BpB2spUsvSBeiuexsn7zHB7wp/G7ZdShaogVC0zTWODVL5BEpo7pP8GdZGnIX8rRd+FWbg+6CIJgIZTqSjqcO3Ve8oPHpFK4DSIXf2L0EpV79ka2wJ/6LttBKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2dhhtxJhBlQx8wE3c+YvQnKcApqwQbph3c61DCz64ak=;
 b=TwLCF3MjkoktuZElrGvu7JFuBpaeXQnOTqTacQWcHJ3mltjqXklRV/+uHp6CO8F0CFM6aLBJZ9u1zOwb9t7k2tSpNriqQk/JFdMOppz6eK6PqlWB0ZcUll8xB+5fQLmqgNQBz6Ogu2n5cxY4g5u1WpuuZAnO1h7uG6OKlxOwrePnbbmoLQoH+8SDw5LK+mG303CNAa3v1jzxDOOHiNjA4nCzte5erLrZ4BuHUSv7bvFZSGMbTfsHDlPDcdkKPgvuQaEpcupmcbhCCpjFKSOsXQYk8/3F4cdy2OsTA/o2loEQXNnFkJqi9XVkiPh4ipks5O2ixnya7kdtOTwskOyWlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2dhhtxJhBlQx8wE3c+YvQnKcApqwQbph3c61DCz64ak=;
 b=Bk9R1MJ6pVcMJ4IHBYJpRB2Pv7FxVEkPujJmU8QbEzY600f1bGgVSBQ4BxMWrxCZ8RW8kMBag/G8ToO+4hrszeSV6yC2Sx4Tpy8NrbQfgX+A2oRds63+DTBz/c7XlDnY0yw9jflMuEMadjvczJBpSnSZUKt+CVv52GmLJMusjejmXOwfD1+S24a83j04mrE9/av3yU15cJDyUS+yosiTvvvobntyCjOB/g6tcvbXifQeXseFp790d6sDFdasTXTfALJGaiyBs7cMiAge/e0VhXp8Jpnk3cQUwYC/v0A8xLPf9Pz974Ej4zlgEwWqn4JRLqqwtDkVD0dlVG9Nfa5J2w==
Received: from TYNPR03MB10226.apcprd03.prod.outlook.com
 (2603:1096:405:3c1::21) by SEYPR03MB6507.apcprd03.prod.outlook.com with HTTP
 via P2P; Mon, 30 Nov 2026 02:00:15 +0000
Received: from TYNPR03MB10226.apcprd03.prod.outlook.com
 ([fe80::ff5:e524:cf10:5d7]) by TYNPR03MB10226.apcprd03.prod.outlook.com
 ([fe80::ff5:e524:cf10:5d7%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:00:15 +0000
Message-ID: <427050aa-43f9-4113-8e84-cad6f3958300@amlogic.com>
Date: Mon, 30 Nov 2026 10:00:10 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] Add Amlogic S4 audio clock controller support.
To: Jerome Brunet <jbrunet@baylibre.com>,
 Jiebing Chen via B4 Relay <devnull+jiebing.chen.amlogic.com@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Michael Turquette <mturquette@baylibre.com>, Stephen Boyd
 <sboyd@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261127-clock_audio-v1-0-cf3ccf6b2bf0@amlogic.com>
 <1jmrquwrco.fsf@starbuckisacylon.baylibre.com>
From: Jiebing Chen <jiebing.chen@amlogic.com>
In-Reply-To: <1jmrquwrco.fsf@starbuckisacylon.baylibre.com>
X-ClientProxiedBy: TP0P295CA0032.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:4::20) To TYNPR03MB10226.apcprd03.prod.outlook.com
 (2603:1096:405:3c1::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR03MB10226:EE_|SEYPR03MB6507:EE_
X-MS-PublicTrafficType: Email
client-request-id: a0bb0859-ea8c-43ea-8841-26746a81801f
request-id: eb2e16f9-3cfc-469a-d8a8-08df4e85ad17
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|366016|1800799024|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|921020|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022113327099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 6t2HlUfbowJ+bmOnGLupKoJZb8Cj6Gkc6eKhjPJYVVfRGeJRwrY4T4nFxYGfe7DJMsFozKFaH27hkshDRToGdxD4L6BQqCvWnXFMyFfTTOEsj/+1qo5st2JAdvfyszizI/c3s7mB860ZPKU8JcUUCxvRKPX5lP8aE5QRP/UmBtgrclcCZuSwAEq4WjlahXJixoy87b4oJN/Z3CefRyM47uTsKq+S+7pZ/i2EV4HmnkxKuzoTfV3RHvAork7eghM6tFwJmByXOvFLg5FoN60fz382whgfejKQosvdUxADxjdDZH5u7LmGq97Vh52El/FQSnpMMd6Fn0oPTKLoRAkrJC6/dBrLNr4Inmxsj5iKEI19I4A10sG71ODSW2xpUWVErZ3Npy4VpitereCPCTUIg8x7xGCftYZd8bARzK6hYQedfXCFrjnwqwCppiEAzB4Z9zDD8QTxlCsoFoMv1tGGzkQsyjYeMBiSDMnQecnJ793gPip/vR/59im9ly/zcJ0yXvNvVghfXH61X08qgGqCAOCWDUFsU76HIxf09/Wm7Ssos2L7bgfXgYHkufLHG1jTZTuXA25snPvnvee6EkpuMtlxHwBgct41jIMUBG43djhX9fDnAQI4hoWr7TdHnpmvTfhgssWePD2mVFUE9Gp6sgAFatlaOCDLIBoHFl4fNk09cCpSUtKlT02OpDCHFGpPiejhREe31MWcoxPccdD5oA==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022113327099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aDdzZXR3Z1lDdk5ZOWUrK0ZUa0FRMDF4bERwL2RjNmlNajZWeXQ0aGo3UG9q?=
 =?utf-8?B?NFcrYUx1NVluMitCMVp6OWMyN2ttWmpaNXBlS0FUV09mdGp4Q0RCUlV4bEZu?=
 =?utf-8?B?Vk9OSEhTSTVJWlhIdzdoR2hPOThZZ3JsRk9IWkxFU3hyQ2tra3N5djdDUUlw?=
 =?utf-8?B?eDlJKzFpdU5Cc1NLbUM1a053SUVXZk1pc0hVQk5KdDNuelFkS3U3UGdNcWNM?=
 =?utf-8?B?VVU3bGI3T25YUnA1TC9qUStIeWthS1htQUJDTTJVRXFxMHBKWC9rSkkxV1Q3?=
 =?utf-8?B?eGN1VzUrZ25jdWJyL21yZkJzUmp6QkpkVmcxWmpiMHNqQVF2TGtGRHU2SlZ1?=
 =?utf-8?B?cWZyTHlKMkFjZ0w0VjcrVGdOcVR5d2R3TnZsYlU1VGRTeTgxcFpReTRPM2oy?=
 =?utf-8?B?bE5lWElJNlpGYXEzT0NRMktuMmh3dzhtYWJuSUlxTmdNTkxMQS9rOURYVFdp?=
 =?utf-8?B?MCtmVzBaaWRvM1BOWmY5cWt2S2Q1c2EranorS3ZHVzVzWFlmNzhNMVJyUlg2?=
 =?utf-8?B?S0xCM21DV1JzcE9MaCt3dGJDaS9kek1hYjZNT0VCUmNSdGNGUHVhckN0bUFO?=
 =?utf-8?B?QUExK0p3VE5sYXNrbjdoNHNVZG52V2pkeC8vaGJodWVoZUFmWTF4ZnZXaTNs?=
 =?utf-8?B?cFZLUUV2UGVHb3dEcW4wNytxc1hzTnhPSE9YazBpdGlHemEvU2VCWlVNbTRs?=
 =?utf-8?B?a0VHV0cxamFzZUdoUVZkQXhEMHQrWEpLRWJ4MWVPSXhmSDUvL2piWlAxMGJ2?=
 =?utf-8?B?eTlpZVNZZzRHNW1JbjcxQ1FhNU5KRWFzbTR3NFB0QzJERGhFbkE1c0hPeUhI?=
 =?utf-8?B?NVpWckVzR1RrZzA1ZHp0RWVKZkpGMzJnc1c2Y0s1R1J4dXI0eXpSTkNqRVBS?=
 =?utf-8?B?SlE4RnBpNUlRd3NIVFZSK2ViYzdISHJZYlVKRnhGV1VncTRuVHQrRDhBREJV?=
 =?utf-8?B?c2d3NGRuYk9tYUxUbWRrQWExajZObytUUlZnMnorc201TGRjSU9DbFh4Rk9p?=
 =?utf-8?B?Yy9EOXpPbmVRL1VxY0tkVmN3YldqampERURDV2p6Slk0a1lKUDF6VVI4eG5M?=
 =?utf-8?B?MUxUNnlSc05VblFGUGNsSk5HbUd1Q2JGaUsrSXhLMkg1ZlRjdFdvYWk0eGd2?=
 =?utf-8?B?LzBQZmxpSkhIT2J5SjExU0tuUVc4Zm96UC9OY3QyMVNxVkxpaDJScUhqZlBl?=
 =?utf-8?B?clB6TUpoYThLSWdNcy92S0xjYklOZDVNeGdOdmxOQlRmN0xDNisydkRDWXNB?=
 =?utf-8?B?S1luZGdYQllxbnYyMWF3bWVvMlMzbENyanJFRk5mcWoxUnYzVkdwMm0zVkta?=
 =?utf-8?B?MWNlbzBvNkE2aEJ1QStVOVkyVkxHRE5zN2IrRWNFRnR3OFkwaDFaRU9Fbk14?=
 =?utf-8?B?MmRoTmhLMTBUS3hyRHZOeEZlV1ppbDF6VkwrU00vYkwxa1QvaC9reS9XU0pC?=
 =?utf-8?B?Y283UXVSbzFFNXdrME56YUV0OHZFYVA1SG01dGR5bytOTlpWeFlJVW95ckNw?=
 =?utf-8?B?d3FsaXJuV3F3YzVjL2xFRzRDREIzQnAwN21uNTk3aS9WdFE5cDlsT051Vm5j?=
 =?utf-8?B?TnhMNDdmSUZmeGUwbmVWa0pFUzhwaEJxK0tUNGNnVnFiVVB5ZkU1RVY1aDAr?=
 =?utf-8?B?cEd2aE1sYkQ5MldVS2tsK09ITkxGdkdiVGhQYVhWYTRJdXRPTEYyc25ucUs0?=
 =?utf-8?B?ZHp2Vmk2QWlxUXFoZDNqMWNodDhoR3JYY2lSdnJLbC90NkpyTm1zelpodEp5?=
 =?utf-8?B?TzhxQW94RXVNRGtPSXNxeTlyUTFuVkFIVU1UL1J6T2RDQnVFUURsRzdibnk1?=
 =?utf-8?B?M0FuQnJNL09uNEU4R280bVJoWVc4UEdyVXNXYzVVZ1VXaG9NV2dYeVpaMi8w?=
 =?utf-8?B?L0E5bVNJWEFNR0FtOHlyZUFReksxNlVzVVMxc3ZTTHByVkxhQXN1QWphNytH?=
 =?utf-8?B?WG5ISEo3V3QzRzB4Zm80OGhLL2lpdk1RTjlxRzZJL3lNODlpekJrR0I3am1X?=
 =?utf-8?B?TnNlVkF0QUxuWnRBYU1UeVA4UzhLSFgvaXYrY2oyeVBRWDVWbWt6UFpVZTI0?=
 =?utf-8?B?ckJVcVYwNnAyU0VUazhEbERXVDVmUVVmYXFDdmlSOWZVVEphNERMQ2h4ZUZi?=
 =?utf-8?B?MitCNklsV1ZPSzlkd3MvSURLd3E2VUtsMzVHNXpWNUFIMTZiQ1dvNkFWVDhV?=
 =?utf-8?B?YVcybkZzd1RlSmF4NHcrUHZtUUloZWVSSWFFSW5ETkJROWtoL21KUElmdzYv?=
 =?utf-8?B?QnB2ckpLaHZTZjBtUW5ydVVONGRjNnRYNHZmL0hScW9CbnhkWmIxeUZoLy8r?=
 =?utf-8?B?V0kxOFpMRzdCemdUTzZuYUhwanJkcWd3RjY2N3lmVStRcmNyQk5BTHdOMFkr?=
 =?utf-8?Q?5o3B3q79b+xjTEyQ=3D?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eb2e16f9-3cfc-469a-d8a8-08df4e85ad17
X-MS-Exchange-CrossTenant-AuthSource: TYNPR03MB10226.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:00:15.2999
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yhkwsuf0CLgiSZ1vF4Q2pfnQlFy8VPh/HRFZWGcycZ++IRj0SLvGwFyURUlv9CqG1eiq1XdAgqT0yLj4Q7BD54pM2GIFUSiwNBVRGUdO2OQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR03MB6507
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_180029_369599_595AF2ED 
X-CRM114-Status: GOOD (  14.86  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CuWcqCAyMDI2LzExLzI3IDE3OjMzLCBKZXJvbWUgQnJ1bmV0IOWGmemBkzoKPiBbIEVYVEVSTkFM
IEVNQUlMIF0KPgo+IE9uIHZlbi4gMjcgbm92LiAyMDI2IGF0IDE3OjExLCBKaWViaW5nIENoZW4g
dmlhIEI0IFJlbGF5IDxkZXZudWxsK2ppZWJpbmcuY2hlbi5hbWxvZ2ljLmNvbUBrZXJuZWwub3Jn
PiB3cm90ZToKPgo+PiBTNCB1c2VzIHRoZSBleGlzdGluZyBBWEcgYXVkaW8gY2xvY2sgZHJpdmVy
IGFuZCByZXVzZXMgdGhlIFNNMSBhbmQKPj4gRzEyQSBjbG9jayBoYXJkd2FyZS4gUGFkIGNsb2Nr
IGFuZCBkYXRhIHNlbGVjdGlvbiBpcyBkb25lIGJ5IHBpbm11eCwKPj4gc28gdGhvc2UgcGFkIGNs
b2NrcyBhcmUgbm90IHJlZ2lzdGVyZWQuIFRoZSBjb250cm9sbGVyIGhhcyBhbiBpbnRlcm5hbAo+
PiByZXNldCBsaW5lLCBsaWtlIEcxMkEgYW5kIFNNMSwgYW5kIGFuIGF1ZGlvIHBvd2VyIGRvbWFp
biB0aGF0IG11c3QgYmUKPj4gZW5hYmxlZCBiZWZvcmUgdXNlLiBUaGUgbmV3IGNvbXBhdGlibGUg
aXMgYW1sb2dpYyxzNC1hdWRpby1jbGtjOwo+PiBwb3dlci1kb21haW5zIGlzIHJlcXVpcmVkIGZv
ciBTNCBhbmQgZm9yYmlkZGVuIGZvciB0aGUgb3RoZXIKPj4gY29tcGF0aWJsZXMuCj4+Cj4+IFNp
Z25lZC1vZmYtYnk6IEppZWJpbmcgQ2hlbiA8amllYmluZy5jaGVuQGFtbG9naWMuY29tPgo+PiAt
LS0KPj4gSmllYmluZyBDaGVuICgyKToKPj4gICAgICAgIGNsazogbWVzb246IGF4Z19hdWRpbzog
YWRkIFM0IHN1cHBvcnQKPj4gICAgICAgIEFTb0M6ZHQtYmluZGluZ3M6Y2xvY2s6IEFkZCBhdWRp
byBwb3dlciBkb21haW4gZm9yIFM0IHNvYwo+IFRoaXMgdGl0bGUgaXMgbWVzc2VkIHVwIC0gUmVt
b3ZlIEFTb0MgYW5kIHByb3BlciBzcGFjaW5nIHBsZWFzZS4KPiBBbHNvIHlvdSBkaWQgbm90IGNv
bGxlY3QgdGhlIHRyYWlsZXIgZ2l2ZW4gb24gdGhlIHY4IGJ5IEtyenlzenRvZi4KPgo+IE5leHQg
dGltZSB5b3Ugc2VuZCBzb21ldGhpbmcgbGlrZSB0aGlzLCBrZWVwIHRoZSBzZXJpZXMgbnVtYmVy
aW5nCj4gcGxlYXNlLiBUaGlzIGNvdWxkIGVpdGhlciBiZSBhIHY4IFJFU0VORCBvciB2OS4gTGlr
ZSB0aGlzLCBpdCBsb29rcwo+IGJyYW5kIG5ldywgd2hpY2ggaXQgaXNuJ3QuCgpvaO+8jCBzb3Jy
ee+8jCBJIHVuZGVyc3RhbmQuIEkgd2lsbCBzZXBhcmF0ZSBvdXQgdGhlIGNsayBjaGFuZ2VzIGJh
c2VkIG9uIAp0aGUgYnJhbmNoIHVzZWQgZm9yIHRoZSBwcmV2aW91cyB2OCBzdWJtaXNzaW9uIGFu
ZCByZXNlbmQgYSBzdGFuZGFsb25lIApwYXRjaCBjb250YWluaW5nIG9ubHkgdGhlIGNsayBtb2Rp
ZmljYXRpb25zLgoKCj4KPj4gICAuLi4vYmluZGluZ3MvY2xvY2svYW1sb2dpYyxheGctYXVkaW8t
Y2xrYy55YW1sICAgICB8ICAxNyArKysKPj4gICBkcml2ZXJzL2Nsay9tZXNvbi9heGctYXVkaW8u
YyAgICAgICAgICAgICAgICAgICAgICB8IDE2NSArKysrKysrKysrKysrKysrKysrKysKPj4gICAy
IGZpbGVzIGNoYW5nZWQsIDE4MiBpbnNlcnRpb25zKCspCj4+IC0tLQo+PiBiYXNlLWNvbW1pdDog
YTBjNjY2YzI1YWVlZmQxNmY0YjA4OGM2NTQ5YTZmYjZiNjVhOGExZAo+PiBjaGFuZ2UtaWQ6IDIw
MjYxMTI3LWNsb2NrX2F1ZGlvLTc2ZWVkN2VlN2NhMgo+Pgo+PiBCZXN0IHJlZ2FyZHMsCj4+IC0t
Cj4+IEppZWJpbmcgQ2hlbiA8amllYmluZy5jaGVuQGFtbG9naWMuY29tPgo+Pgo+Pgo+Pgo+PiBf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+PiBsaW51eC1h
bWxvZ2ljIG1haWxpbmcgbGlzdAo+PiBsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcK
Pj4gaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxv
Z2ljCj4gLS0KPiBKZXJvbWUKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMu
aW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LWFtbG9naWMK
