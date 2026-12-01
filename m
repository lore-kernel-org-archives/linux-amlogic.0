Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D476606A31A
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 10:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tHh1xCP/;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=V5FziVAJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x+/L1vt21KSBG5V9GfPDc381iTc7A6b99JsD+fgapdM=; b=tHh1xCP/ZINubDyL1nBZyU55M3
	xAV089+YyMUNvjR9tef4DN72VoU11FEmrAa57MquZ+agfRnMFJkfOw7TTmEkxyhXJgXuq7XV6UfHH
	x8TE0bMhYdte1PbzDclIo1hAFMf17Vbqxj9fjPHxzsjVabwIjK/WZUtIMJWLb7YtoCpubdLG/j+24
	e7UR0cbtgcllTgR45pSxorLYNrksmg/V6JsN2iILK485/uTgdIknorob+CNJ2EbjVLAJszKqa5IBp
	tuKK2wpxz48mxJnN7omEwCP3UZskK2lLQ5yB61+Ywl8R1qAFQoh09a1cuqwSZv2P+T48w67A/V0yX
	pp4fgMww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKhp-00000007IE0-3m6X;
	Tue, 01 Dec 2026 10:03:25 +0000
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKhm-00000007ICi-49eE;
	Tue, 01 Dec 2026 10:03:24 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lDTJVxKXdk47VEUQn54F/eNF/AoBK2OeBIMq1yhXqpIeSL++Fi0UbqaulhNeOiQzR9oMlNvmgkZ/K2vibfXNJb01JaBKMNtUDln7k5KNebTV7cPVIj7R2aJYqBah/mP44JUKYsoKcu+meooSnQvsPwk1AXKBgCKBn0a0XcMiQY/bIkKH2NbDgCb6Ld8k5JO/OKOScO42NpLqT8Q7u2D1JifdKxRPa2C6JrLB8pQjOt5Wj55OGpLqoEICRielswuGILEpioJkOn+TDg4eq/KtJHU58FSwiJHqnjcjqYOpojktRD2EQOzWY8Y7r+bz5GpOXxbFCslqQlGQ3eHNyXrefA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2MO5Zl0hO6erX5v9brSbklXvrGgt7OAONyfDqzv69SI=;
 b=Y3rQlUlUHCsfsP8ziWr2F1yDG4lagCEtKNNbX3cdgOUOAweKwCdXbcbSMqA//00M7SQjP3e1wb5fp38MMudapIVsqu9nhBgilSHHKcHQ0FaCxJz1FpZpB+iKDjXKPC4+A2Juj4ktfktKp4/OWnIJ8QWy4JLCxbWWAKv7pdbLnGbxZlVQOKAMU0mm7S38hBUZK3VxYYKZh+SBiR4kymSmO1MnkU7b1sqekTgiTH20AHPfqwuS/QjDODdsBgFrCqN0uz4SMWzm3+mzyij4FhuPgi/w0Rz0qf7WWwXptTan1x1/vbd3kUvLUYI7pcU3N+Q+KJcFHN+2XLJEvoF4kIYUlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2MO5Zl0hO6erX5v9brSbklXvrGgt7OAONyfDqzv69SI=;
 b=V5FziVAJfnNvoPa2DErs6zDiIlpgyjJXLHk7iWB3k7jRfIePTyb+rtNGGt/h0CcKt6QO33/uG8BQPzBw9kni0ANthaUKmV07QH9gfB5KLkP5cwgV+PgOrdjmh2IFwuRtldnZ/+tKZHX5xo2oI6iySvbAP7u+aJSiXCba30IR/GZL/LsvZ8VmniLvtczbfQX/1wgmj+a1iFr15EGZ3uTcETWK1felSGxD0I7uR/NwWavReou/OlPQYMSMoDX58neLaTWTiYAEiMDjvMJ5I/D8iIUtb8aEJg3ZZhsWhSGhW9RD9MoczYONUovUK2d7iZQUlNM5sPDHTcuhIaK2L64A5Q==
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com (2603:1096:400:289::14)
 by OSNPR03MB9582.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 1 Dec 2026
 10:03:19 +0000
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4]) by TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4%7]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 10:03:19 +0000
Message-ID: <49f483f0-9fa7-4807-941d-9948204cd409@amlogic.com>
Date: Tue, 1 Dec 2026 18:03:14 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/4] pwm: meson: use bulk API for per-channel clocks
Content-Language: en-US
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 linux-pwm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, Alexandre Mergnat <amergnat@baylibre.com>
References: <20260827-s6-s7-pwm-v4-0-d28a2015177d@amlogic.com>
 <20260827-s6-s7-pwm-v4-3-d28a2015177d@amlogic.com>
 <aw04uiBecd2apFgW@monoceros>
From: Xianwei Zhao <xianwei.zhao@amlogic.com>
In-Reply-To: <aw04uiBecd2apFgW@monoceros>
X-ClientProxiedBy: TPYP295CA0038.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:7::15) To TYZPR03MB6896.apcprd03.prod.outlook.com
 (2603:1096:400:289::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR03MB6896:EE_|OSNPR03MB9582:EE_
X-MS-PublicTrafficType: Email
client-request-id: 120c45b3-235b-4c2b-bf47-9353b9facaf6
request-id: 491d8097-6457-4707-b892-08df4f925345
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|366016|1800799024|11063799006|4143699003|6133799003|261009223027099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|22082099003;
X-Microsoft-Antispam-Message-Info: 1lhjTqSEjTktpfDk7R8zFslncvi76VfXzVJRv8aUid8gIigbeJ0X4SYU+SD4/qXnVACiq9PKMgsOMysdCJp2LM7/xiu8aG5g0nzKV+7ab/sBkj7DiIeAVoQM+g3PIgzsaYwnGqxk9Q35y9YuUYkEQPE0b7+ZYKRuwxMRFvobTIHH9Qv/RK4+LPIA/TgdGevTUiR2+WsiLOj0gJ3xEsC9ObYgZX1JLKJw0iC5XXRH0Qh5/Timoo1nTiDcQBeISzcG87Hgyh0L/fFHXTAxTfxTt/2X38Dnr1ZBV7j0aglt0z44sjoIxRc4uAOQXblaU5G99y2RDXEh8vc7Uy5S8FrbMEwNzm3sX1vut7ZF7PrfxKyFcfztuCfUvnv/87TwsxJ+72dVcafqmvGt8MdxkunyvQwjNiJ3hcjlFvlCzMsWl5aQcDRuhabTKWC1kwCzfQ3hGBhyQY7ZoMcZ8MfFlaNCLAVTO5Tg9w+2TvDC0TIbSzfzoeaa9zxtlJwcBHQ+NlfKjn1lk1AeUYThyZ5tVJ96InVhGncuJHRfb5S40sEJQZ6CC1rnmH8u4OV6iSO/T3LM1rJuy7XWL76t4QTFKlU8gzb2u1MSmv0Dw1pek690gBOyG3NOYwHpJVpiHxEtRp2r
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VmVRZ3RSRnZFZ0hqMUxZK00zYVUrUDNCaVRBbjZscStMT05DSytHazVOSm4r?=
 =?utf-8?B?ZEVlZHZMVjVUQThxR3hTTGNPQUU1Y2RNUjNJdTRNbUdnRkZ4dG9PWDVaaDVM?=
 =?utf-8?B?M2ZxRlhySldBdEhmYW9oWDZ0THNZUVJWOElaWGdPd3hiL1pjYkQ0Z05HMmZH?=
 =?utf-8?B?SFhZT1pyOUNkdk16eDdySlNCcnVMQmhJa2U1R0RmWEZ5UjhldDVGQ2tLZFp3?=
 =?utf-8?B?M2NrNDdMMXhxTWo5ZFFDMU5kRFYvK1ByQ1o5NTAxU0VPblBSMUNDZUVmNTlR?=
 =?utf-8?B?ZCs0S3ZzczlSdUkxdnZEREJrQXJSN1diZFFTYy9pd1dUMEljcWt2N2RKVWl3?=
 =?utf-8?B?cktRVTRkZkh4Y29iUTBwdnNNK0dXVXJIenJDeTdRVnVJOU9jMGtURVg3anQ5?=
 =?utf-8?B?YURuYi84bjc5YkllY0xJU1RUQndGOFlTOUNPRUtYbW1tTjZ3bXd3SWtTK3N6?=
 =?utf-8?B?WFMvQ2JObHE4S0p5djNDdHgwRjY1YnlPS2JuZitEdlgvM2N5NGY0a0V5c3c3?=
 =?utf-8?B?Tm42dDFpQTN0RXhpYVVPOHVCZWp6TXlldW9KZ2l5dmlYYzRzcUx4TUtXdkUy?=
 =?utf-8?B?d05LNi9LQmNacjYzc0phRWlZa0JPZklwcFBWK25qVUQ2N09DV2o5TnpZaDVw?=
 =?utf-8?B?RG1SMnUzdHpjQ0lXTmR4T2IyN05CWHQ4eEJPU0VmSE9EYjZ4S3pnaVQyQWd3?=
 =?utf-8?B?MUNHV0EyZmhjZDJpRzZ4akVlUkQxSWlZMUZhYzNiMjI1OEEyV28wbUREQjc4?=
 =?utf-8?B?OUNJWERKNDJId0V4V1NiZ3pxMTVwNEJ3eGowaG80MTdqeTdIWmh6R3lPVXp3?=
 =?utf-8?B?YTBUeEVzU0lBczdPZGx3U1lqOHA0N3pzMEpYendSMUlGbThpT240V3d3VW9i?=
 =?utf-8?B?Y1ZLNi92L0JKaStzT2J3eFJYVTQ5ZExaMzE4aDBheldxNHZpMHV1OFlPRzlR?=
 =?utf-8?B?OGRSZmVFMXZySU51eGdiNVRvOEk0UXVsbU85OVViK3BiZDYrUjNOV0w3c3o0?=
 =?utf-8?B?cnhPL21WMmk1b2FSMlg3clFVd0F3NjdOMFVpMmxFWVJWeXlhRERZcjB5eS9l?=
 =?utf-8?B?Tm5HMG9NV0RwVjlPWEJFUHJUV1hINDBpWkFXcGUrVkFVRnZxQktFaG9ITWtP?=
 =?utf-8?B?eFA4eTU1WWtoVTBub2xCZUdOQkx6ZmFGZEQ0U3BoQ25DVnlQNFBINWVYLzN5?=
 =?utf-8?B?MDhEcHd1dUg4QklKWHpJZWo5cm1rZXJhRlEwZ3Fkci9kbkNDTXZ4R0hodlly?=
 =?utf-8?B?ZUhZU1VLd3JHZW10Uk9sRGRGeGVwcGhoNHJ4TzFqcDNxS0lSSG5wZUkydlAx?=
 =?utf-8?B?SXoxMit6ZjlwZUhwWDAwaHNhUnJkQ3Rkc2xiVkpibUhWWnFZN0Rrang2ck9I?=
 =?utf-8?B?ZE5udG8xd1hQM1lFQlFYQnR4eVhiYitrVnMxVFNTQkJJdlNEZjMxcGpsa3ZP?=
 =?utf-8?B?MnBqUzBwYy84em4zdVF3ZGM1RHl0cWhKT1dVd0d6VlMzSWZHUFUvZFZSNngr?=
 =?utf-8?B?cWtQY3MvTVJZK0FhbWR6TDNPRWwzby9PUDk5L3VMYXpyNFpxK3BPSmFnb3d6?=
 =?utf-8?B?cWo4YjJpNU1EWEo5VXBkY3ZGbFRERWNxZTlpOVRvRGV5RnVnamtDMG1aU2tj?=
 =?utf-8?B?Qm9jU2RxbVVNS2tvUW1QQjFmN2hPUFkxK2pLUmFJd2Q4Z3psMzNMQnNobEx5?=
 =?utf-8?B?UjYvSkZlYm1yYjZuaTVxTEpVc2xUVGJtTitVajNJYVdrQ243eHkrQmQ3NmNT?=
 =?utf-8?B?RmVlaXRibGdEZm9hRmI4SmZlU2p6Y1pjT1dXY0tCUTVmVWNoS1FtRU45ak1k?=
 =?utf-8?B?TlNMT1hkZkIvOTY5QWY2RitoYmxhQVhsUlhwT3Fwb2NZV1hNdjk0aGlSd1RU?=
 =?utf-8?B?T2ZpczlYakF3UmNydkVNY2NFVDdQWlJLTmRPZmM5YXhUTmx6VXN1dGFGaHFw?=
 =?utf-8?B?UlZIUFR5ZkNMTGNvbDZzY3Fidmhqa0VLczFiN1kzTjhqOVhzNlVxTmMzWlBy?=
 =?utf-8?B?UHNpeXVDTTMwYUdRTDdZZmlBY2pWV2dmNzEyMlRBY1hjcFhRWlQ0blA3THQ0?=
 =?utf-8?B?T3N5ZVRtbVl0eDRMcmFJV21SRERXeHdWby9qTXVNbG5lY08wZ3FDeDluU3Fi?=
 =?utf-8?B?TGpLazI4RWUyRW92ck81cXhHeEdoeXVPWldHSlhMQUgzSkJHeVZYeWozajd2?=
 =?utf-8?B?NEFFZ044OGp2elBpR0doYmV3M29sUTF5YmN0NTI4VkNrSXdlRHF2QUhvbHFK?=
 =?utf-8?B?eXZPcDJSWUdiVEFBdTRLOHIvd3FUNUloS2VlL09RYk5MVUgzRGhqdHB0QVV5?=
 =?utf-8?B?M1lzZ2dvSk82OUNkSUpMR2tHcmkzSFRTRXRKdEdQSTNRNHB3Q09yUT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 491d8097-6457-4707-b892-08df4f925345
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB6896.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 10:03:19.2444
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xXzcxsGgoBd6PooIlqfIh4594BUG81BS6D5TPN7JA+gyrsb4Woxn/hRCzK7NH+ufgF2xtPjfzPc3PaQMS7NbZ+EbBUjiPrgiXptC1Y7izGA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSNPR03MB9582
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_020323_038313_C3D0DBFE 
X-CRM114-Status: GOOD (  10.94  )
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVXdlLAoKT24gMjAyNi8xMS8zMCAxNjo1MywgVXdlIEtsZWluZS1Lw7ZuaWcgd3JvdGU6Cj4g
SGVsbG8sCj4gCj4gT24gVGh1LCBBdWcgMjcsIDIwMjYgYXQgMDg6NDA6MTJBTSArMDAwMCwgWGlh
bndlaSBaaGFvIHZpYSBCNCBSZWxheSB3cm90ZToKPj4gRnJvbTogWGlhbndlaSBaaGFvPHhpYW53
ZWkuemhhb0BhbWxvZ2ljLmNvbT4KPj4KPj4gVGhlIFM0IFBXTSBkcml2ZXIgY3VycmVudGx5IGdl
dHMgZWFjaCBjaGFubmVsIGNsb2NrIGluZGl2aWR1YWxseSB3aXRoCj4+IG9mX2Nsa19nZXQoKSBh
bmQgdXNlcyBhIGN1c3RvbSBjbGVhbnVwIGFjdGlvbiB0byByZWxlYXNlIHRoZSBjbG9ja3MuCj4+
Cj4+IFVzZSBkZXZtX2Nsa19idWxrX2dldF9hbGwoKSBpbnN0ZWFkIHRvIHJldHJpZXZlIGFsbCBw
ZXItY2hhbm5lbCBjbG9ja3MKPj4gYXQgb25jZS4gVmVyaWZ5IHRoYXQgdGhlIG51bWJlciBvZiBj
bG9ja3MgbWF0Y2hlcyB0aGUgbnVtYmVyIG9mIFBXTQo+PiBjaGFubmVscyBhbmQgYXNzaWduIGVh
Y2ggY2xvY2sgdG8gaXRzIGNvcnJlc3BvbmRpbmcgY2hhbm5lbC4KPj4KPj4gVGhpcyBhbHNvIGFs
bG93cyB0aGUgcGVyLWNoYW5uZWwgY2xvY2sgaW5pdGlhbGl6YXRpb24gY29kZSB0byBiZSBzaGFy
ZWQKPj4gYnkgTWVzb24gUFdNIHZhcmlhbnRzIHVzaW5nIG9uZSBjbG9jayBwZXIgY2hhbm5lbC4K
Pj4KPj4gU2lnbmVkLW9mZi1ieTogWGlhbndlaSBaaGFvPHhpYW53ZWkuemhhb0BhbWxvZ2ljLmNv
bT4KPiBJIGFwcGxpZWQgdGhpcyBwYXRjaCAoYWZ0ZXIgc29tZSB0cml2aWFsIGNvbmZsaWN0IHJl
c3VsdXRpb24gZHVlIHRvIG5vdAo+IGhhdmluZyB0aGUgMm5kIHBhdGNoIHlldCkgd2l0aCB0aGUg
aW5kZW50aW9uIGZpeCB0aGF0IEFsZXggcG9pbnRlZCBvdXQKPiBhbmQgaGlzIFJldmlldy1ieTog
dGFnIHRvCj4gCj4gCWh0dHBzOi8vZ2l0Lmtlcm5lbC5vcmcvcHViL3NjbS9saW51eC9rZXJuZWwv
Z2l0L3VrbGVpbmVrL2xpbnV4LmdpdCAgcHdtL2Zvci1uZXh0Cj4gCj4gV2hlbiB5b3UgcmVzcGlu
IHRoZSBzZXJpZXMsIHBsZWFzZSBtYWtlIHN1cmUgeW91ciBiYXNlIGNvbnRhaW5zIHRoYXQKPiBj
b21taXQgYWxyZWFkeS4KClRoaXMgcGF0Y2ggZGVwZW5kcyBvbiBbMi80XSwgb3RoZXJ3aXNlIHRo
ZSBidWlsZCB3aWxsIGZhaWwuCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1hbWxvZ2ljCg==
