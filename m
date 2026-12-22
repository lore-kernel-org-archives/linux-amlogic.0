Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD49606A31A
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 04:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MfLihnQn;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=ogifIP6M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HdtP7rDB6Ync7lTREGvl5sABd9bnYWEjcEComWUoYoM=; b=MfLihnQn8jN0N5rr7BqFmo2EWa
	bOL0imPea9NpoivhM5wUpAuprkor4IO2u0mQFD1NgJCsbtLPBUzI0viFZURc5NsBcwtrj81T0vtmq
	sTuN+aISphiPgRQs0MHpXVJJfA9QuVTMr3DDfUnKpWyPAm0kr7GQaZ8sD0cY8RwwMScFrtzMO1XqM
	dwg4oqwZNHIPA5eWf1EKnoJEAzY2xPGjtk0nzALRbuhSn6zNaznvrq8uxZ3Cp3ifmYC6nKUrvKA6G
	d8hdOvUPv5E8MDuLRlrbythDwlnQ59NxttFHqMgwDkBS2vyfPxXHsBSURq31o0mjRgP4ai6ywGAvj
	k78EdX8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrb7-00000009fvg-0tBd;
	Tue, 22 Dec 2026 04:35:37 +0000
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrb3-00000009fuj-3Ekv;
	Tue, 22 Dec 2026 04:35:35 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eawXC5hdFRouUc0fbohOAwgXBFyz8Ex0qn2xjGkGgGT0JrgCp/x76JViXmUyR6TePCpSUJIps3uYfy5bdIl9RCV6FFFqSK6BjhsNTte68CRrU/XOisr5pHfmmZGufQfCQPoIVUhmz+s9sBw+JXcfvYFrna3jEVrIUlmA1TKgdri9WY59/WjT2VQslHay4S3RsFyBERAyg5SXYKNjE+rxNF6wOtBgpij+9lQBMGAZ/lin5glVPe9Xm0J2AG86efCYI5gGUv6ZMvdoruXh23bjksaYbJ8gAFt7RPW1jHRr5x53hII5dO4ooNL5b22FJ4v6q32DMtYDWuVTC/940DDW4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZfRiYlpAQcs808kaZ0JjNtldEjOvSuv4IMpkyW3zb+o=;
 b=a5Vl+ZS/7allKhvds7zUGuvWZsbwrdmcLI0u5wsu9WTHogzkI1PvZxq/A0A3Uddj4Qla/6o3clPhK+LoCJtbrhdDaW6N/E4r5oNh0SiBGSDCPlR891Xi5vXbHleDYE0bj5ALV12exlbc8x79oSJRwGS7nanAm661eXCaTf6hFNlU1v5Y0m2b6/qnm1c1B6E7e27ygMnoyf9NcKBCun3uBFDhnq7CvjkX9NiUE8B29wpq5gYBAJ1ZE9lIR4dzXyAuWlPgHEmbQBBuAjyGOoE9eZDOmu7p8id5Etg1ddN/Mwk39EmlCACnMvpt2JLfyyr3peTYFytBtXqCfxGGgk+2aQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZfRiYlpAQcs808kaZ0JjNtldEjOvSuv4IMpkyW3zb+o=;
 b=ogifIP6MQTTOeHrDkMc9d4gdQWlb8aEatYGZyeUx8SXFr8+xt0N2YmCi8VW5s3fqesUY/g/BuPaVFgcWYt4e62St/+ykGIB7w13VQrutDBbPRZTkv9smLPTLmZZepdq8GO26ipwp+IfM7gjUbNPZpdc+2MdIVJdKcyvCUwUfUHZW72dAPtUYOSkRRAHe4Xe6DuMfEfS2/xzCI0qfqU58Q5irJkljhfXjXDdECokD0nDzSkXf2LUTJnZcj1ZK2aNg+MlaFbo4hZTcymrNkxUxpGmwzVxAXOhZFjDKY9X1Md2PooiPGZqi0Km0+rRl/ECKex8UjDC9bbWhH1o0xfnrAg==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by KUXPR03MB9931.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 04:35:23 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%4]) with mapi id 15.21.0731.010; Tue, 22 Dec 2026
 04:35:23 +0000
Message-ID: <25249fa0-cb0c-4102-be2c-9e37f225ef1b@amlogic.com>
Date: Tue, 22 Dec 2026 12:35:20 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] clk: meson: Add Amlogic SC2 support
To: Mayank Raut <msingh2127@gmail.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Yu Tu <yu.tu@amlogic.com>, linux-amlogic@lists.infradead.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com>
 <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
 <CAEsGsFkTZiFM98McBHi2SJqmS_NOCCq=sDq-KZhAUSBYdEJi4A@mail.gmail.com>
 <e6eac847-05cb-4488-af21-0c9c62e297bf@amlogic.com>
 <CAEsGsFnzw3VU_bUnrABpxLD3zD8zVYiPEz8YSh-TyP-jb4EafQ@mail.gmail.com>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <CAEsGsFnzw3VU_bUnrABpxLD3zD8zVYiPEz8YSh-TyP-jb4EafQ@mail.gmail.com>
X-ClientProxiedBy: SI3PR01CA0004.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::15) To KL1PR03MB7149.apcprd03.prod.outlook.com
 (2603:1096:820:ca::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|KUXPR03MB9931:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3fb3686a-7b18-4238-8713-e580f4534086
request-id: 1982b91c-9090-46f2-8461-08df5fe4fe57
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|366016|18002099003|22082099003|10067099003|261021123027099003|261022105027099003|261021121427099003|261022075727099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|6133799003|56012099006|5023799004|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: DX0wppRZ21xf4xCM1TejOiTAcEmGwYRJnXH3Qm5lyW+rqWx/Ma0RB9hYzku3EB9WVdR77AXJiZK325wjSu5VrpebFdryNAwClmYex6Um+zJjIvnGjRJYkN09q9QIefKZSCwALQrlMXMmaTFDgyf55TZLgifxA81hkTWZoc1IPKVYkXPxUcdrlVaFp+dHGssGV+Ny5qWQqL7mqNxuoQGKi9KHBs0X/6rcHZl/B6J60KOKL4hZEOe9ejxjiZYwI669VIIngPTqfooJRlTwcH/mIPW4bIH9WqeOGE7bfdaWFNMpJ76JZz6wEr8q9LlmkLB/aCt/qMCmV6s2g7N7/XYBNkVe8umA8QTN2mrimpCKSkDgg76LlwpD6zV4zpKeMoTvcxJqRE2HOEi1v7MfOb7MzWA/eIYsvGZKMK/6iVjY+qrxTcu3sJgoFMip2WA8S9ICpnG2PFEGOJK83tjERWktZCbnjAIRMZlD7KP7hpOASwTHBgtN3BGMScjkqTivPsc5FDwakeQHm55ZSpcFvVFOIQT64UVEYkwPxGpWP/2yDPKvDsfIOKubjJHSGkyGnIFfykxb/YhYHK3f6+dbc6nGfw8IvYWvfkB4J0NH6iLWI/beclDBVJnynQ96OcnYuG1Y
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(18002099003)(22082099003)(10067099003)(261021123027099003)(261022105027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(6133799003)(56012099006)(5023799004)(4143699003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VmlwYWRnWlFEekRYZm51Vm1UejUwaU1CeWVvSVUxeFhpMlRqaGtxNk82eCtS?=
 =?utf-8?B?MS94RlBIV3NMNmhsTXVBd0dOYWtXNUpPY2IvK2ZId1ZKNk95UVczT1F2OXBM?=
 =?utf-8?B?SkhFaVdYUjc3M0F1alRSV0R3ZkEvcG0zcUI4eXZzR0p2U1l1aUFLcFJIMStR?=
 =?utf-8?B?UDBISEk2V1NtNUlPME9qNmllaStxVlJ5WHdGYTkyTUNZOVNaTS9PRG14Nldx?=
 =?utf-8?B?OXRpQk4yM1J2S3Z1SWVZcW5HZHh3SGJhMmMrMVZqMHBGRUphMlRBNE1pZWJ1?=
 =?utf-8?B?dXFoeHlCM2ZwY0lzaEtGT2ROVEEyMjR2elVRaWpMMTFFNUtjb2M1cDhzOWRk?=
 =?utf-8?B?SHAzcFB6VUdxK0o1cU5XSXNPaktYZDBpYWhDUTN3RndxMVo3NE9NRDBJNFBS?=
 =?utf-8?B?cFJMdWlwTXFLWGZ5SlpQcUpraWYwVmI4ZkNTT3hLZGpUaGVub0hpVU1QUWdt?=
 =?utf-8?B?Z3FnTnNjLzhES1Uyci96bHpkSWwrVU00UERFU2ZvdFpCdE9wSHFNZG1yRnRz?=
 =?utf-8?B?N0VaWHBwR2Q2cjUrREd1KzlwdzNnV2dSN1FLNnhLNllSS1ZPNmNJWFJmNExV?=
 =?utf-8?B?UnFZdk9aTHhVT0d0S0xKVWd0bTNqaVlrZ2UwVlNCREdSbXVQeDIrWU1EbjdB?=
 =?utf-8?B?ZHY1VmQ4bzZsTi9OdjJ5Q09IaUZIeEE2UEZqd0RCREZaM3Z3djU0TFd3MmJy?=
 =?utf-8?B?QjZsMjZSS1Y2QnI5K2luMjdIdXdmT2Z5MlVxQ2tIOURrV1AxS1pvQlQvdHFM?=
 =?utf-8?B?MldkYzJhMmRWa3BnSzZ2ZHphZlFLMisyNnZPUzBsUXFCbnArV2w1K0l4VEtL?=
 =?utf-8?B?b0tybk5PQ0R2alp4SHFJNnNrSHVmTDZ2eWI1WVMvVFFwZm4rOCt0OEUyOEZk?=
 =?utf-8?B?ZDVRYWdxQjRmSm9TTmNkMzY0UldwNERyaURpY1VQdStLVlRXM2tKREdRYU1Y?=
 =?utf-8?B?VWk0cXBtTk9CUC9CUU8zRGJaNDRmNklUWXIrUk9ReHk5L1hwU0VmWS93QU1k?=
 =?utf-8?B?aHRvMU5QRVV6VFhRbXNVOTJzZUxNWGFqcmVOc2NyTlovbUk4Z0V5NUFzM1Bi?=
 =?utf-8?B?bkZBUDBCYWd4ci9kZUpxcSszM0VKWkFrVmhBS1FXUG5RaXc1cngxeWp0bTVU?=
 =?utf-8?B?SVlZSkJNZUUrL3J1VHZRNE1QVFYzdHNrSDVYaGpFc0NlRkxRYXVkcENDcC8y?=
 =?utf-8?B?WDdEZ2d6TFNaV01uRVg3MUdQWVNFUVQ2VU01a3M4RGNidTBEUnc4NnZHRXpM?=
 =?utf-8?B?aDBmYTYxUmJwak1YWTU4dWd3UVhIaGNpOHB1TWhFd3MySjdSSFJmUHVBZlJE?=
 =?utf-8?B?V3ZvQlZrS1Jxb1FJU3k3em42TWxrbnIyWmk2UiswMmNvU3NqejdmZlVrYTRB?=
 =?utf-8?B?emFxRjhnWEQvQUorUi96aUhNRXIvQ3I0OWZReHFpYS9GMjlLdlFqM2tlNk5D?=
 =?utf-8?B?OWVxRE1WY1QrYkh4YWRKODdSazE5M2g2bGYycnk4MmhSRW5ZaFlJbk9sSkJ0?=
 =?utf-8?B?TENuZG5uZVJRRUp3RWR0ZWtjRHVUb29WcXNJS0lnQnMvNmZHdW15cHg2UU16?=
 =?utf-8?B?ZUo5RTlVTVNEU1BWMUlqMW1peHhCR3UrWmZLbGpKQkdtVEgyd2xYOEhJL3Qv?=
 =?utf-8?B?ckE2dVEwbzB2b3N3QUhtclMxZjVvQkcyTW1TMWk3QjhxT2t5ekVyVkwra280?=
 =?utf-8?B?U2Z5ZEdkR2N3WU82U0dyQlozbmxNb0JVNlV0WjBqVUh1TGg3dVNkcmxtQlVx?=
 =?utf-8?B?bFdHditKcUxId1lzaWMrQzljaDIxNy9QTTJMdlUvSXJ0TER5emJKZ21GMVVQ?=
 =?utf-8?B?bW9pdnU5Z21pYjE5dGRtOHZ1Nk12UVhhalBzYkZGMEFoaXhTY2Y0c3V0dGRR?=
 =?utf-8?B?NENNcGpwQytlZlBwRFZvL0t6Zmo5RWFtS1JuemRkSVkyNTNNbFA1a1FmUEFH?=
 =?utf-8?B?YzdXNWdZMEE1TmptaDBnamhSUVNpK1AzWXFxRzZUQm80OEg3QWV0bUU0WkMy?=
 =?utf-8?B?MkhPSTRjTUdIQzVGWVdVbmNSOHN1RjFMSWdFNDcxdWpNQ2l6UEhaeTlsUE81?=
 =?utf-8?B?TS9LWVAxM3ZEYU1TN0NqWGRyNUlEOG5OU3ZmbU1TNkM5dlJwUTd6S1h0WGNl?=
 =?utf-8?B?VitxL1g5cDFxVnl2d3Ntd2ZvczQ1VzVyaTB4d3VCK0lYUlpJV2JjckZHMTJW?=
 =?utf-8?B?Z0Nia2NGUFpGYlhDS2lXY0pjckcvaTFlZE9lL1BlTk8wV29za2NYL2dOU3M1?=
 =?utf-8?B?a0Zkd1ZtcVpveDZQZFluTDNRZDVSakx1OUgzMWdjT3J3QU5CQ3pZVjJzUHM2?=
 =?utf-8?B?UU9UdVZ4ZlFONWNxYk1VQUJXcDBGV1pZVDZ0YTErK09qWUtlQ3NoQT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1982b91c-9090-46f2-8461-08df5fe4fe57
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 04:35:23.6031
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iF+NHOyMalE5HvwC8dK87Un4+tbkDuLm8yEj8AcF0FTc5sCSQsByMSdmyM1vc3UeUuEa3j437thy9z+rN92JCw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR03MB9931
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_203533_822126_C2723D04 
X-CRM114-Status: GOOD (  13.98  )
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
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ck9uIDEyLzIxLzIwMjYgODo0MSBQTSwgTWF5YW5rIFJhdXQgd3JvdGU6Cj4gSGkgSmlhbiwgSmVy
b21lLAo+Cj4+IFNvIHRoZSB0d28gY29udHJvbGxlcnMgY2Fubm90IGp1c3Qgc2hhcmUgb25lIHNl
dCBvZiBjbG9jayBkYXRhOyBzYzIKPj4gbmVlZHMgaXRzIG93biBkYXRhIHdoaWxlIHJldXNpbmcg
dGhlIGNvbW1vbiBjb2RlCj4gVGhhbmtzLCBKaWFuLCBmb3IgY29tcGFyaW5nIHRoZSB0d28gY29u
dHJvbGxlcnMuIEknbGwga2VlcCBzZXBhcmF0ZQo+IFNDMiBtYXRjaCBkYXRhIGZvciBib3RoIGNv
bnRyb2xsZXJzIGFuZCByZXVzZSB0aGUgY29tbW9uIGNsb2NrCj4gZGVmaW5pdGlvbnMgd2hlcmUg
dGhleSBtYXRjaC4KPgo+IEluIHBhcnRpY3VsYXIsIHYxIGluY29ycmVjdGx5IHJldXNlcyB0aGUg
UzQgSGlGaSBQTEwgZnJhY3Rpb25hbCBiYXNlCj4gb2YgMTAwMDAwLiBJJ2xsIHVzZSAyXjE3IGZv
ciBTQzIgYW5kIGNoZWNrIHRoZSBzeXN0ZW0gZ2F0ZXMgYWdhaW5zdAo+IHlvdXIgbGlzdC4gSSds
bCBhbHNvIGRyb3AgdGhlIEhEQ1AgY2xvY2tzIGZyb20gdGhlIFNDMiB0YWJsZS4KPgo+IE9uZSBk
ZXRhaWwgSSdkIGxpa2UgdG8gY29uZmlybTogdGhlIFNDMiB2ZW5kb3IgZHJpdmVyIHN0aWxsIGxp
c3RzIGFuCj4gSERDUDIyIGdhdGUgYXQgQ0xLQ1RSTF9TWVNfQ0xLX0VOMF9SRUcyIGJpdCAxMCBb
MV0uIElzIHRoYXQgYml0Cj4gdW51c2VkIG9uIFNDMiwgb3IgZG9lcyBpdCBnYXRlIGEgZGlmZmVy
ZW50IGJsb2NrPwoKCkhpIE1heWFuaywKCkFib3V0IHRoZSBIRENQMjIgZ2F0ZSBxdWVzdGlvbiAt
IEkgaGF2ZSB0byBjb3JyZWN0IG15IGVhcmxpZXIKc3RhdGVtZW50LiBTYXlpbmcgInM0IGhhcyBo
ZGNwLCBzYzIgZG9lcyBub3QiIHdhcyBpbXByZWNpc2UuCkkgcHJldmlvdXNseSBjb21wYXJlZCB0
aGUgU0MyIGFuZCBTNCB2ZW5kb3IgY2xvY2sgZHJpdmVycy4KQ29tcGFyaW5nIHRoZW0gYWdhaW5z
dCB0aGUgaGFyZHdhcmUgZG9jdW1lbnRhdGlvbiBpcyB0aGUgb25seQp3YXkgdG8gZW5zdXJlIGFj
Y3VyYWN5LgoKVGhlIEhEQ1AyMiBoYXJkd2FyZSBleGlzdHMgb24gU0MyIGFzIHdlbGw6CgoqIFND
MiBoYXMgdGhlIHNhbWUgZGVkaWNhdGVkIEhEQ1AyMl9DVFJMIHJlZ2lzdGVyIGJsb2NrIGFzIHM0
CiDCoCAoQ0xLQ1RSTF9IRENQMjJfQ1RSTCksIHdoaWNoIGhvbGRzIHRoZSBjdHNfaGRjcDIyX2Vz
bWNsayAvCiDCoCBjdHNfaGRjcDIyX3NrcGNsayBtdXgvZGl2L2dhdGUuIFRoZSB2ZW5kb3IgczQg
ZHJpdmVyIG1vZGVscyB0aG9zZQogwqAgY2xvY2tzLCBidXQgdGhlIFNDMiB2ZW5kb3IgZHJpdmVy
IGRvZXMgbm90LiBPbiBTQzIgdGhlIEhEQ1AyMl9DVFJMCiDCoCByZWdpc3RlciBpcyB3cml0dGVu
IGluIEhEQ1AvSERNSSBtb2R1bGUuIFRoaXMgaXMgY2xlYXJseSBub3QgdGhlCiDCoCBtb3N0IGFj
Y3VyYXRlIGFwcHJvYWNoLCB3aGljaCBpcyBhIHJlc3VsdCBvZiBoaXN0b3JpY2FsIHJlYXNvbnMu
CgoqIFRoZSBnYXRlIGF0IENMS0NUUkxfU1lTX0NMS19FTjBfUkVHMiBiaXQgMTAgaXMgbm90IHVu
dXNlZCBhbmQgZG9lcwogwqAgbm90IGdhdGUgYSBkaWZmZXJlbnQgYmxvY2suIEl0IGlzIHRoZSBI
RENQMjIgc3lzdGVtLWxldmVsIGdhdGUsCiDCoCBhdCB0aGUgc2FtZSBiaXQgcG9zaXRpb24gYXMg
b24gczQgKHRoZSBzNCB2ZW5kb3IgZHJpdmVyIGRlZmluZXMKIMKgIHRoZSBzYW1lIGdhdGUsIHM0
X2hkY3AyMiwgYXQgUkVHMiBiaXQgMTApLiBUaGUgU0MyIHZlbmRvciBkcml2ZXIKIMKgIGV4cG9z
ZXMgaXQgYXMgQ0xLSURfSERDUDIyLCB0aG91Z2ggbm90aGluZyBpbiB0aGUgdmVuZG9yIHRyZWUK
IMKgIGN1cnJlbnRseSBjbGFpbXMgaXQuCgpTbyBmb3IgdGhlIFNDMjogdGhlIFJFRzIgYml0LTEw
IGdhdGUgaXMgcmVhbCBhbmQgd29ydGgga2VlcGluZywKd2hpbGUgdGhlIGhkY3AyMl9lc20vc2tw
IG11eC9kaXYvZ2F0ZSBzaG91bGQgYmUgYWRkZWQgaW4gU0MyIHRhYmxlLgoKPiBbMV0gaHR0cHM6
Ly9uZXN0LW9wZW4tc291cmNlLmdvb2dsZXNvdXJjZS5jb20vbWFuaWZlc3RfcmVwb3Mva2VybmVs
LysvMzgyNjk0NGE5MTYwYjZlOWI4Y2M4ODNkOTY5NmJjNTE2ZjRjZjAxOS9kcml2ZXJzL2Nsay9t
ZXNvbi9zYzIuYyM1NDMyCj4KPiBUaGFua3MsCj4gTWF5YW5rCgotLQoKSmlhbgoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFp
bGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
