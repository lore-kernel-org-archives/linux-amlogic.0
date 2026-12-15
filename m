Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E254606A321
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 12:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0JOc/4n1;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=UAxub72z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7bD+THVsfAYvbuSffJRBUMBJGm4nycNCBoOGkS7Tqss=; b=0JOc/4n1iWei37pQuUOQSVJzb1
	jxMRh23ZJB98iyom3iXZEpc3rkC4enR8oamE137LCQFJWXqg0OpVIPOP8cYXyyeh0DCb2pVLlQKDE
	a9TR8kkgfSpQcHdwkrH4/smYZL1ozq1WlnImg/dhG1cEhpDD402xBOGqnZov0AZf2Fqe/pX1c8FoO
	MIi0RTCdOcu99FoPUmzkuVrMLfqTCthDqqozs/6RUjHBjC+rDqWJ0mJLSwxDVYolEZbgCZCYQeHx0
	K5SR3DheW92IzyroFQsrsne1DnLxdz8RcUtecPTvGVYD77pi7z8O4E/cm1z0bqG7T1xxp6LxHNIFg
	AoGkLr8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRMB-0000000AQLL-1Y91;
	Tue, 15 Dec 2026 12:10:11 +0000
Received: from mail-japaneastazon11022081.outbound.protection.outlook.com ([52.101.126.81] helo=TYPPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRM8-0000000AQJk-2cOp
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 12:10:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bNkHSQQB/e+OtXJOV6OZz0HOlZT8xklLPzsbOCKQmU258Gr1kncuKs0vjdXOvTXRNPzHv8TlsLVLAu5Q+tZ6n4KRK5e2ovFXjuQT/kljGr2UBCXdOFAzRMEAbzMRWiLm9V2EVImSg6e28JTRvxWMRLvh8ugGtL6MzFdyQlJ8oRax2eyWAJWRC2fz42dH0sDUObgkJ7KheFOUiSCPB0HsC0Z8gdJDuez4n/C1sDg9Mfklv/zUAdbeFa5c9NmLLLqSthcFw59Ra2q9psF7xkwZY96AFbiJ/tEUHzdcg8QZvZFLsHjWZL9u5YmI+qHmlMbGJarzJcFLXu6Hskg0RjAXvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mVQarqnkrIkol9gh2ChlfdLPkiAPCbTwPblXygwGrrM=;
 b=lw9RKloY22RPgD5pd+IoKX4v/AYoaH5+aiTp3M4RzndX/qOKwDSzyvEV46zkyex7ed0qHlPHa8xVouzBns1YKK/zZtdGlsvCAnM3M8XK8cMa/FM1iESo/RpE0Ykug8FMNwedOfRLbMmCML7Zt9y36oXlScIMeXfRPYsZTHv85sCPVJUM+iqTPy0XbITW3s8NqwjCAbImssv/FK8dzmtZmlR/muYVOE0/dt4pm0+qv1FQ6WHNrIVnktHCVU+MXas0rIeJeQ1sNlMK2clTpxAn9hbfP3iXDy/ENBH/xBMwGMmFvwWAVX95B1W6toONCRiWg4KHFupwZKPY7Pg8N/ANtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mVQarqnkrIkol9gh2ChlfdLPkiAPCbTwPblXygwGrrM=;
 b=UAxub72zJJ+JRbaL81PxIZgZdSJJe0H1O3Frd8sIPUIG8kWoWV1nKkkILVyg3rANIsoGYmZmEDUq2YJUl4jTyfoPiVJ1ZEPn/RzT3zZwDTbPYe/vBjkX9NtFx7udTm0oXn7gVRUEwHAHUWzblDmZHs7+nC3BxnuxJRTR8iKeXctDra9os3Jz245I3IqvcWEySjhQL2N/YB/A+6kx3jgNZwzaRYI9YD/jQT7RcxEYMS3IiA2dHE4UofgfFOT5sskp3H1s7iGjjzMP9r6KFyTvbURDD3KZA/fXiyWZZxlMKnsEcbUtnmJf1pPTj0CJkcBxKUMYxqdVzeN3G7vwFol8Sg==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by SEYPR03MB9485.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 12:09:59 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 12:09:59 +0000
Message-ID: <e070be0d-3166-4ceb-9203-4ca028bed7da@amlogic.com>
Date: Tue, 15 Dec 2026 20:09:56 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFT v4 13/14] clk: meson: t7: Model the PLL pre-divider as
 a divider clock
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-13-c9c808b4a7ad@amlogic.com>
 <sashiko-outbox-260967@kernel.org>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <sashiko-outbox-260967@kernel.org>
X-ClientProxiedBy: SE2P216CA0013.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:117::8) To KL1PR03MB7149.apcprd03.prod.outlook.com
 (2603:1096:820:ca::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|SEYPR03MB9485:EE_
X-MS-PublicTrafficType: Email
client-request-id: f9418851-5afb-45dd-89b9-51cc0cf12a06
request-id: 9646dfee-2628-4886-81d6-08df5aa45723
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024|18002099003|22082099003|10067099003|261028144727099003|261022113327099003|261026140227099003|261022105027099003|261021123027099003|261009223027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: sxiOsYS0JXP1NSDuSXIix4OAORAECG8RMnIOryMSrZBD2nOt/pGduL7/YmrhKiOkX4tyOcRRnn1RI5Z2ZmPxGpuTBYCFFJCPxs/pTp1ezy8OD2djA6HNs7OjnmI2XDZLQ8qU4V1Sw1hfwlY9GUwYmKUgpL0Fu9o3df8GqOLvSKxX5cnsjXpXqq+3T1j7mO2iLpny0An/BK7WnIBAljjcKbY5sxtCbcxGLd+RmqmKtE9nMscyfjeffnpctH8KeZ1ZGPcDhFYpdGHUewwAoJynZjfbUuwsvwgpiGQjTRqU2ahl53FjM2h3yk7mQ0zXAB6KdMi2dwut30Tf6jposYdecJdM0AlEee+seNwz9qaBIkSjraKioHhTVHBAY7MuT5aBWX49olV8uNooCo9kg9e6INUkxQ2WafPLsUddaXUJkIZ54Gq8YtL1goyapw085cMg6z3ky9j4eBber985xB9oVwoCRsDrjG4vrgV3jzxpWM25VDvtT3r0jroZtxH9bPrwpJPo+jNQun7GzSJw2RuWD09D9EKc5tChFB6dJkUlt6L7RCOMS7QfbRnZui2l3B8QjMHDx1WPuJ7sllVm01WDee/V4bgafZLB/njBW7kNyN0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022113327099003)(261026140227099003)(261022105027099003)(261021123027099003)(261009223027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VFp6MHVuU2xpQ01FMGg2aVZ3Zk8yb0FkV1M5WVFXNUZMSFR0b1hyNEVsZlE2?=
 =?utf-8?B?ckZyL2VCL0llcDJEVHU3THovWWk4T0xHYkZFaExXdUVZcjF5bGJ1cEM1RjlS?=
 =?utf-8?B?K0dGTEV3WTVYcWhaZXM3YU5qMHRNQ1U1d1VFSnJhM1V6N2VrZWVxNkcvZndU?=
 =?utf-8?B?RlYyVU9ZUCtOYS9EMi9RQ1dncndmUG43NEY3SUVWa2NzSzh5WGlERFRCWGMx?=
 =?utf-8?B?OGF5aEg4WXJIOWFyc0FlMVE4WUw3aFk2VVlzWnhvclY5T0dFc3Z2cWpGUjk5?=
 =?utf-8?B?eWYySEIyV2ZzVGhGa254S1JuWHFURnBLYkFBMUE0U0E3aXFEMVRlTmpKamtD?=
 =?utf-8?B?SGtYK3U1dlhQVEZUM0p4MG81RVYrQjVWbXpOMmJLREV2aVhZc3dva2xMR3NH?=
 =?utf-8?B?eVhXOThnbzJSYTN4Y1EwMHU3eFJzOTM3R1RxUmsvamJST296S0JxYlhGd1Zh?=
 =?utf-8?B?b3YvaDRzQXBlSkcycVo5NVlGdE55d2dsU3BnZkFyL0k4dEVKOGgySDNkWEk2?=
 =?utf-8?B?K0hYMTJXSXdibnZBQ09GcG1ERU1ZMVVOT0VrUFBLbmRKeXNqUkJFdW9sZVRH?=
 =?utf-8?B?SjlaOHdnalEvUGVLMUlJYnV3WVhQOGxnbm90V1dKNmE1Rm5wVXgzRTkvNHFE?=
 =?utf-8?B?MVpFajRZcml5MkxYNHhVdFpFVHJFbi9sSE02WXN5aWtTRy9zSVlScVVXY29l?=
 =?utf-8?B?OXRvTHYvY0p6aWI0ZjhidnRoMk1DV2NYM2hkaGUyQ1B0bzFWbWYrRVh2TDh1?=
 =?utf-8?B?dGo5ektydjZCdU52cHUxRFpBUFNXK2pESXA1Z2djSGNOTEtQUExuVXozTTFW?=
 =?utf-8?B?aldHWnlmOGVBSDBtWjdrdnZ6dmVMZmhEVFdPVU9iNXJYOWllU2p0SVpXdUlJ?=
 =?utf-8?B?LzR6bzFobWplRmhJODNRaXBoSm5WWXlWR29rbGZGRGZIa09SQitXZVVPR2hs?=
 =?utf-8?B?NmJVeU9TN3FxTWl1azc0cXVMRlA4d3JIbVJDSFVHeG1mcUQ2a2dvOTdrck5R?=
 =?utf-8?B?U2twR0lTTmFJeFRyZjlEWlE3UjZMUE9XdGtFNlZNRjJhMWRYeUxUSlRUdk15?=
 =?utf-8?B?L1BpRHhXSklCZXhiSDE1bENuaWU1ek9odHpTUytVZWVrRVJDRWxONlZtYWF1?=
 =?utf-8?B?dTF3elh5TU16UUN4K0htK2JQMGpNN3JGd01hRnNSWUZGS3BMTUpiUEg3RVpp?=
 =?utf-8?B?UU9pazZJRUF6R0tZQW40bVdPazhwenFjZkc3NVc3QytQRlpHaEp6SFdNTmda?=
 =?utf-8?B?MUxkRG5jWHlmWmIvUnY0VS9lQ1Y5aURlSnIrK0pQZTFyM0NxZFVMY1pGUksx?=
 =?utf-8?B?djhaUmZmMU1IVHgxblp3eGtsSVFzMUtiby9acWVFU2UrWFNCckx6Mm40aGpQ?=
 =?utf-8?B?MUREbXVudVJpZldnSHJtcnM2YlZ3SFI2Mk9xWndTNjNKbGE2VDlJbnp3RnpG?=
 =?utf-8?B?YkZzSWhzd2FUS0h5aGlHaFVoYW0vZ0t1R1FMSHBTSDYzUSs4ajN3S2VVRS9U?=
 =?utf-8?B?KzduaDBjWEJPOUY1R3Z4RDBCM0F6dlpOWmFYWm0zcW9WQWFIMUZiQjBrMS84?=
 =?utf-8?B?UHhsTU9vYU56cUxrNTRKc3dpa1ZSQkdoVkw5akoyMzVYVDc5R1NndjlRNUZ5?=
 =?utf-8?B?Q2dPQi9PSGFSQ1JZK3djWUFPRDBwU01MMyt0YXZDZEluSUtoU1p3V2M5Wk9Q?=
 =?utf-8?B?Z2tYUm9YZGp2Q1JiUmQvemJUUEJ6Ni9kRnFaSXh4bkhLZGlXWFc3RGsybkkx?=
 =?utf-8?B?eldMMlVxbXFjNHkxajMvM2RqU0EzYVZsd0didUVUemY5bmtVZU80K0ttaE9K?=
 =?utf-8?B?Z2hqZjcrWG1RZVdiaUE0SW5CSGlKZENlaWZXRHRUTzBBSHdkdGZCRzdXL2lw?=
 =?utf-8?B?MXZMeDRFbHowRDdCSnJRbUdmdGpFendjNnZYTUpueE44ZFFSM21wNGhzTkNa?=
 =?utf-8?B?Z0YwaHNzQzFGYVBzWXpUcGRqN0JQNWw1U0t2RlBnemQ2Q1lXZXg5d25iQ0NN?=
 =?utf-8?B?VlpxWTVlMW1BMldvVDh0aS9HclkwMk1UYWZSaDNUWExZQVJLUy9RdEdJdnFL?=
 =?utf-8?B?TWkxb1I5OU1kcnFCNkhINlNmbysxZ1NEUFEvNEFDVW5PZVdyRzJqRXpKeW9Y?=
 =?utf-8?B?RGM3Wml2VVNPcU9hWkZyUUM1Snp4YjBZQUc2U0s0cEREbWNESy9RSndoN0ZD?=
 =?utf-8?B?bHd0YXZmdVMwUnF2aks1R1FXaUsrcGRmZFQ2ODRmamZYL2pYRjgwZG9VQVB3?=
 =?utf-8?B?QjEwOU5ReDVLbnkvTEtDRVRmOEorOWxZSnd3N20wUmpSYjhsQk9nSTFVWjJU?=
 =?utf-8?B?Qmc4M1EzZG5GbUhKVzFmTVRqRzRzL09mNW1RcWo3NFMrdTBBM2xlUT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9646dfee-2628-4886-81d6-08df5aa45723
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:09:59.4084
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: julxUsm+3RZ9VgobuXXuWv9QSroH7ZcAKjIG4kXshkqTQt+5bgKaPpEP9rtMKA/cRVJ4MWGdy134PeGWNtRtQg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR03MB9485
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_041008_669812_1F70BF2D 
X-CRM114-Status: GOOD (  15.89  )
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ck9uIDEyLzEwLzIwMjYgODowMCBQTSwgc2FzaGlrby1ib3RAa2VybmVsLm9yZyB3cm90ZToKPiBU
aGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAx
IHBvdGVudGlhbAo+IGlzc3VlIHRvIGNvbnNpZGVyOgo+IC0gW01lZGl1bV0gY2xrOiBtZXNvbjog
dDc6IHN0YWxlIDAgSHogcmF0ZSBvbiB0N19wY2llX3ByZWRpdiB3aXRob3V0Cj4gICAgQ0xLX0dF
VF9SQVRFX05PQ0FDSEUKPiAtLQo+Cj4gY29tbWl0IDQ3NTM4NWVmYjc1OWM3YzBhODIzNDRhYTk4
MjAxZWE0MDNiNWVjY2QKPiBBdXRob3I6IEppYW4gSHUgPGppYW4uaHVAYW1sb2dpYy5jb20+Cj4K
PiBjbGs6IG1lc29uOiB0NzogTW9kZWwgdGhlIFBMTCBwcmUtZGl2aWRlciBhcyBhIGRpdmlkZXIg
Y2xvY2sKPgo+IFRoaXMgY29tbWl0IHJlcGxhY2VzIHRoZSBQTEwgbiBwcmUtZGl2aWRlciBwYXJh
bWV0ZXIgb24gQW1sb2dpYyBUNyBQTExzCj4gd2l0aCBzdGFuZGFsb25lIGRpdmlkZXIgY2xvY2tz
IGFuZCBtYWtlcyBlYWNoIHByZS1kaXZpZGVyIHRoZSBwYXJlbnQgb2YKPiBpdHMgUExMIERDTy4K
Pgo+PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9jbGsvbWVzb24vdDctcGxsLmMgYi9kcml2ZXJzL2Ns
ay9tZXNvbi90Ny1wbGwuYwo+PiBpbmRleCAwYTYyMmY0NWZhMzY4Li5hYzZhM2MwMzQwNDg4IDEw
MDY0NAo+PiAtLS0gYS9kcml2ZXJzL2Nsay9tZXNvbi90Ny1wbGwuYwo+PiArKysgYi9kcml2ZXJz
L2Nsay9tZXNvbi90Ny1wbGwuYwo+IFsgLi4uIF0KPgo+PiBAQCAtMjkyLDYgKzM0MCwyNCBAQCBz
dGF0aWMgc3RydWN0IGNsa19yZWdtYXAgdDdfaGlmaV9wbGwgPSB7Cj4+ICAgICAgICB9LAo+PiAg
IH07Cj4+Cj4+ICtzdGF0aWMgc3RydWN0IGNsa19yZWdtYXAgdDdfcGNpZV9wcmVkaXYgPSB7Cj4+
ICsgICAgIC5kYXRhID0gJihzdHJ1Y3QgY2xrX3JlZ21hcF9kaXZfZGF0YSl7Cj4+ICsgICAgICAg
ICAgICAgLm9mZnNldCA9IFBDSUVQTExfQ1RSTDAsCj4+ICsgICAgICAgICAgICAgLnNoaWZ0ICA9
IDEwLAo+PiArICAgICAgICAgICAgIC53aWR0aCAgPSA1LAo+PiArICAgICAgICAgICAgIC50YWJs
ZSAgPSB0N19wbGxfcHJlZGl2X2Rpdl90YWJsZSwKPj4gKyAgICAgICAgICAgICAuZmxhZ3MgID0g
Q0xLX0RJVklERVJfSU5WQUxJRF9aRVJPLAo+PiArICAgICB9LAo+PiArICAgICAuaHcuaW5pdCA9
ICYoc3RydWN0IGNsa19pbml0X2RhdGEpIHsKPj4gKyAgICAgICAgICAgICAubmFtZSA9ICJwY2ll
X3ByZWRpdiIsCj4+ICsgICAgICAgICAgICAgLm9wcyA9ICZjbGtfcmVnbWFwX2RpdmlkZXJfb3Bz
LAo+PiArICAgICAgICAgICAgIC5wYXJlbnRfZGF0YSA9ICYoY29uc3Qgc3RydWN0IGNsa19wYXJl
bnRfZGF0YSkgewo+PiArICAgICAgICAgICAgICAgICAgICAgLmZ3X25hbWUgPSAiaW4wIiwKPj4g
KyAgICAgICAgICAgICB9LAo+PiArICAgICAgICAgICAgIC5udW1fcGFyZW50cyA9IDEsCj4+ICsg
ICAgIH0sCj4+ICt9Owo+PiArCj4+ICAgLyoKPj4gICAgKiBUaGUgVDcgUENJRSBQTEwgaXMgZmlu
ZWQgdHVuZWQgdG8gZGVsaXZlciBhIHZlcnkgcHJlY2lzZQo+PiAgICAqIDEwME1IeiByZWZlcmVu
Y2UgY2xvY2sgZm9yIHRoZSBQQ0llIEFuYWxvZyBQSFksIGFuZCB0aHVzIHJlcXVpcmVzCj4gWyAu
Li4gXQo+Cj4+IEBAIC0zNDUsMTAgKzQwNiwxMSBAQCBzdGF0aWMgc3RydWN0IGNsa19yZWdtYXAg
dDdfcGNpZV9wbGxfZGNvID0gewo+PiAgICAgICAgLmh3LmluaXQgPSAmKHN0cnVjdCBjbGtfaW5p
dF9kYXRhKXsKPj4gICAgICAgICAgICAgICAgLm5hbWUgPSAicGNpZV9wbGxfZGNvIiwKPj4gICAg
ICAgICAgICAgICAgLm9wcyA9ICZtZXNvbl9jbGtfcGNpZV9wbGxfb3BzLAo+PiAtICAgICAgICAg
ICAgIC5wYXJlbnRfZGF0YSA9ICYoY29uc3Qgc3RydWN0IGNsa19wYXJlbnRfZGF0YSkgewo+PiAt
ICAgICAgICAgICAgICAgICAgICAgLmZ3X25hbWUgPSAiaW4wIiwKPj4gKyAgICAgICAgICAgICAu
cGFyZW50X2h3cyA9IChjb25zdCBzdHJ1Y3QgY2xrX2h3ICpbXSkgewo+PiArICAgICAgICAgICAg
ICAgICAgICAgJnQ3X3BjaWVfcHJlZGl2Lmh3Cj4+ICAgICAgICAgICAgICAgIH0sCj4+ICAgICAg
ICAgICAgICAgIC5udW1fcGFyZW50cyA9IDEsCj4+ICsgICAgICAgICAgICAgLmZsYWdzID0gQ0xL
X1NFVF9SQVRFX1BBUkVOVCwKPj4gICAgICAgIH0sCj4+ICAgfTsKPiBbU2V2ZXJpdHk6IE1lZGl1
bV0KPiBDYW4gdDdfcGNpZV9wcmVkaXYgc3RheSBzdHVjayBhdCBhIGNhY2hlZCByYXRlIG9mIDAg
SHogYWZ0ZXIgdGhlIFBDSWUgUExMCj4gaXMgZW5hYmxlZD8KPgo+IHQ3X3BjaWVfcGxsX2RjbyB1
c2VzIG1lc29uX2Nsa19wY2llX3BsbF9vcHMsIHdoaWNoIHJ1bnMgbWVzb25fY2xrX3BsbF9pbml0
KCkKPiBvbmx5IG9uIGVuYWJsZSByYXRoZXIgdGhhbiBhdCBwcm9iZSB0aW1lLiAgSWYgUENJRVBM
TF9DVFJMMCBiaXRzIFsxNDoxMF0KPiBzdGFydCBhdCB0aGVpciByZXNldCB2YWx1ZSBvZiAwLCBD
TEtfRElWSURFUl9JTlZBTElEX1pFUk8gbWFrZXMKPiB0N19wY2llX3ByZWRpdiBjYWNoZSBhIDAg
SHogcmF0ZSBhdCBwcm9iZS4KPgo+IFdoZW4gbWVzb25fY2xrX3BjaWVfcGxsX2VuYWJsZSgpIGxh
dGVyIHdyaXRlcyB0N19wY2llX3BsbF9pbml0X3JlZ3MKPiAoc2V0dGluZyBQQ0lFUExMX0NUUkww
IHRvIDB4MTQwYzA0YzgpIGRpcmVjdGx5IHRvIGhhcmR3YXJlLCBjYWNoZWQgcmF0ZXMKPiBhcmUg
bm90IHJlZnJlc2hlZC4gIFdpdGhvdXQgQ0xLX0dFVF9SQVRFX05PQ0FDSEUgb24gdDdfcGNpZV9w
cmVkaXYsIGl0cwo+IHJhdGUgc3RheXMgMCBIeiBhbmQgdDdfcGNpZV9wbGxfZGNvIGFuZCBpdHMg
Y2hpbGRyZW4gcmVjYWxjdWxhdGUgdG8gMCBIei4KCgpDb3JyZWN0LgoKVGhlIHBjaWVfcGxsX2Rj
byBpbml0IGNhbGxiYWNrIGlzIGNsa19yZWdtYXBfaW5pdCwgbm90IG1lc29uX2Nsa19wbGxfaW5p
dC4KClRoZSBOIHZhbHVlIGluIGluaXRfcmVncyB3aWxsIG5vdCBiZSB3cml0dGVuIGluIERDTyBj
bG9jayByZWdpc3RyYXRpb24uCgpUaGUgUENJZSBwcmVkaXYncyByYXRlIGlzIGNhY2hlcyBhcyAw
IEhaIHdoZW4gdDdfcGNpZV9wcmVkaXYgaXMgcmVnaXN0ZXJlZC4KQW5kIHJlYWQgMCB2aWEgZGVi
dWdmcyBhZnRlciBlbmFibGVzIHQ3X3BjaWVfcGxsX2Rjby4KCnJlZ2lzdGVyaW5nIERDTyAtLT5y
ZWdpc3RlcmluZyBwcmVkaXYgLS0+IC5lbmFibGUgUENJZSBwbGwtLT4gY2F0IGNsa19zdW1tYXkK
Ckkgd2lsbCBhZGQgQ0xLX0dFVF9SQVRFX05PQ0FDSEUgYmFjayB0byB0N19wY2llX3ByZWRpdiwg
YXMgaXQgd2FzCmluIHYzLCBzbyB0aGF0IHJlYWRpbmcgdGhlIHByZS1kaXZpZGVyIHJlZnJlc2hl
cyBpdC4KClRoZSBHMTJBIGFuZCBBWEcgUENJZSBwcmUtZGl2aWRlcnMgd2lsbCBnZXQgdGhlIHNh
bWUgdHJlYXRtZW50IGZvcgpjb25zaXN0ZW5jeS4KCj4gSW4gYWRkaXRpb24sIENMS19TRVRfUkFU
RV9QQVJFTlQgb24gdDdfcGNpZV9wbGxfZGNvIGhhcyBubyBlZmZlY3QgYmVjYXVzZQo+IG1lc29u
X2Nsa19wY2llX3BsbF9vcHMgZGVmaW5lcyBubyAuc2V0X3JhdGUgY2FsbGJhY2sgYW5kIHQ3X3Bj
aWVfcGxsX2Rjbwo+IGhhcyBuZWl0aGVyIC5yYW5nZSBub3IgLnRhYmxlLgoKCkNvcnJlY3QuCgpt
ZXNvbl9jbGtfcGNpZV9wbGxfb3BzIGhhcyBubyAuc2V0X3JhdGUgYW5kIHQ3X3BjaWVfcGxsX2Rj
byBoYXMgbmVpdGhlciAKLnJhbmdlCgpub3IgLnRhYmxlLCBzbyBpdHMgZGV0ZXJtaW5lX3JhdGUo
KSBhbHdheXMgZmFpbHMgYW5kIHRoZSBmbGFnIGhhcyBubyBlZmZlY3QuCgpJIHdpbGwgZHJvcCB0
aGUgZmxhZyBmcm9tIHQ3X3BjaWVfcGxsX2Rjby4KClRoZSBHMTJBIGFuZCBBWEcgUENJZSBwcmUt
ZGl2aWRlcnMgd2lsbCBnZXQgdGhlIHNhbWUgdHJlYXRtZW50IGZvcgpjb25zaXN0ZW5jeS4KCj4g
LS0KPiBTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQv
MjAyNjEyMTAtbWVzb25fcmVmYWN0b3Jfbi12NC0wLWM5YzgwOGI0YTdhZEBhbWxvZ2ljLmNvbT9w
YXJ0PTEzCgotLQoKSmlhbgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMu
aW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LWFtbG9naWMK
