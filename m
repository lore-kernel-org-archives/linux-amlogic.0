Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E99606A32D
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 07:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a8QtDUj7;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=J2pN+VGv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eLh2N0jY7rQBR03/7oz/19kUJ4sj1izW802fIP/rf9M=; b=a8QtDUj7rIS+2MbErbPQ1OKa4r
	dNmtawqkVspdDBbw1LTlkBAkhbqt1XO+zqeM0GytufjX6KjGuDh4LyQ7ivaFvuOmDyr2jYpGMHcjw
	fGw0ttablMuM7YvCiEslCopbjbUT6Twzq/yR4XMswKb/rnwsedKzsnyA4Ip+2szu+7t+YKswzkPHD
	JT4u4mUTXfPz0sHZasPRNdlEHyn6Hcc0pZ83IA4Q33HYYK5dL+Pxv0C7qhkjTNlHGWTOMMGEmccGi
	CQZRoLfIJjhk5fDz5rbhmN6cCLVFyNbft2HRGmm9UIH/CbJu+THNzC5DIL+ujEhINvXCQ6Vp877xS
	pgPWexOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMmy-00000009mUg-1eei;
	Tue, 15 Dec 2026 07:17:32 +0000
Received: from mail-koreacentralazon11023125.outbound.protection.outlook.com ([40.107.44.125] helo=SEYPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMmu-00000009mUC-3Kq6
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 07:17:31 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VHCnO2ASOqCFZiqMe3LF4Oj65hcf1XNClqh1zlbfkDxTGNhVoFd3+EeqkBIsbESbgMmUIZpOjLi9KgAlHlZDswthZp3VlPreFSMKRbfYjGnpbmFPhHt4Lkixdt0FSx5cfc/sqiVrPPCvmJgXDMzpjU76MmKJQ5C6P47lKA6pU1JOPJJSHcd6KntxPmBrlusiWlymDjrK3joR27zC1WZi+2tPu1wGyvGlKNnJQY1LyhzNr76UfMjV8h3d39sRAPh6VdBt/xRusNsnqH0u9YdHKgtvVoBpbs5cnRvk2UX5rTUzFncIRoGlJM7mRE2gtpvV5jH8s0XjWvbvjKXoWkKCFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xPNnyXGlTgMX8paAYPGUBa5wagqboZFWVH1geLYnjZc=;
 b=Yok5pfRvx/ZFZLRw0H24dWrOi7KyCmCFlEOukgjBI7LlrNk/nihta+sq/ldH1ARnjwg2iogJyy/UUiNZ9zGxcuO5t0IPpHlqBcWV5xnsJm62oRwOVOEUAYeJL0tFqD1YvnNsNYLgnhdoJZsQaUO80QIUubOqkB4O9PkjUV5DJ1OB5o0QcrlkQfk1iqauOQacptCXWapN2xKs+WHfluDlYlIffqMYtz/MNq4wspfORAdIDAdYaTWycDG/eD/jX9GBQbybum0peMR5yAd7pHsyxBVAtVeBUAUsXEz+sCEVxrwc5hpND/IczItCce5dQKmbLYDWWtdnM0YJrBUzcOdBlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xPNnyXGlTgMX8paAYPGUBa5wagqboZFWVH1geLYnjZc=;
 b=J2pN+VGvJdQFA3Wr4CaD9HKOAJws24UgmxaIRWq83w9LvuGBNc2zTAlE8mP8nFPpPtAcbfIsODdlVpJQxi+dK/hqHGTFMFmUGnHWINUfDCEp9AHWi/pArluPziWTMB2I8oYnwUqk0bk13+jlnv5BCM/2Np+5L+pbZUGpB0XYLpoHyv5cK9fzxBxf0LKewN9tK9mXHuptBBnYdkg7O1BaM/rISKC8MDUfNW3X9dFbnzNp33GI1T06pE6JpIyq4zd8gzoyjpF0V2xI2RqT+bk3CEIMQKTwoAWjD2vd9tRbQkJj2lE3E/Ynq/NFzvZZiis7yKFKzOGqNABKAb40YK4qug==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by SEYPR03MB7561.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 07:17:21 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 07:17:21 +0000
Message-ID: <a56189ec-1ea2-4488-859e-75857589653a@amlogic.com>
Date: Tue, 15 Dec 2026 15:17:19 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFT v4 07/14] clk: meson: c3: Model the PLL pre-divider as
 a divider clock
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-7-c9c808b4a7ad@amlogic.com>
 <sashiko-outbox-260935@kernel.org>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <sashiko-outbox-260935@kernel.org>
X-ClientProxiedBy: SI3PR03CA0001.apcprd03.prod.outlook.com
 (2603:1096:4:297::16) To KL1PR03MB7149.apcprd03.prod.outlook.com
 (2603:1096:820:ca::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|SEYPR03MB7561:EE_
X-MS-PublicTrafficType: Email
client-request-id: fdf907c8-661f-4d06-88ac-9f47f3db8d1e
request-id: 3d17398e-5170-43f2-1f87-08df5a7b75d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024|56012099006|11063799006|4143699003|261009223027099003|22082099003|18002099003|260925022911599003|260925021311599003|260925021911599003|261021121427099003|261102123227099003|261028144727099003|261021123027099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: +IBVs6+ZGKjHkAG992HYFsFKTmC2MvPeC4aPtYbCMD9GtJF/Tf/QNa/Dw/EL8exT1DZedo96nkbIbxA1dUDa7+M3Tjgnw5tsUti840LrilD6z3bTA/K/BS3ozC9tYW4xrK5M0bkM0AyWp9W5VAVrqoD/Mp8vT002rqk3NZCnqufRqTc6A4y/K4Ujv44mgchScTBo+avgEdZYETCoUi1C2n0L2S+97HT1mfgaZCW1bJVfF3Bz8in6D3bp6UXDONG/ywusOS9YCbJYbEzFnQ/q4qxYUWnlGa77PHTc3yVpL/j1f4iv678tF5loBYt01hVhFMHPxUAkmJhovuLMVNyrnC+foEbNzBBQR+L/0L0gCErcqooDE2sW5BGUJl3/q61Ir97yiUGFRUKO788VjAQ5Y7olRC8xi2doJqk70AOh9gGJa5gwGhlImp4A0P6p/KBCpHTNfv25oFJ4VvnW+Mxps939Ov2KDOSXKqyE84tLROjhKF2tu6/Vt78XqNjwxxPYvO81jYi3+3S6cLc+8VF//zu5Jv6NzslH0sdwa0adbIv+X3eBkKWlofwZrdXW4KqoO/x10/riXE3ABEpWTTdzg/fAS/qyltMOutPRPk5DtZE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(261021121427099003)(261102123227099003)(261028144727099003)(261021123027099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VUZjRGxvV0lkL2ZSK0g0UEwwOGtoYW1oRkdyUElkd1kwSzZSQ0FpajBBVHp1?=
 =?utf-8?B?dldsaStxQjJLVTg5aTI4aE4xRlRCOUMxR0JFeVZ1bkI4KzBVMkNhYktHRDE1?=
 =?utf-8?B?LzJkYUdGQy9NSXJMNjFId09VSm85VGY3UWRqb1IrcGRmVEJ3KzZkalJZb3l3?=
 =?utf-8?B?QXMrbjBPeUQzSGlxL1lENE1lVUJwQUptaFZEcHgrcW16Z3NTMnBHS01QUEdF?=
 =?utf-8?B?RUprN1BsVUMrbzJBcEMzWHpDZCtuZ0VkdjNVMnpWSlZ1SzdycGw2VjVMcDFx?=
 =?utf-8?B?b2I3SC9xNDVtNUFVYTFvN0FoSy9CRURpb1dJR1JXS09JNU9id3EvbWJ1MnMx?=
 =?utf-8?B?Y0cvTDN1VnZab1VhdDJOWkVyUlk1UVdLd0YwU01CWHVQUU5nOUVtcUFOdVFG?=
 =?utf-8?B?bjV3ekR1RTNlTHBVYUp4UWNYdVZhNVVreDgwNjhKVXF3OFIzTTBCTi9SeVJW?=
 =?utf-8?B?TU5MNFBTWTQ5Z0N1MmhCVUh6UmtxdEtubldLMFNFRExGSEh3UkphWDRYTlZD?=
 =?utf-8?B?b2FDU0IxTEh3SEV1M0E5b1N0bFhScG1ESW9VMnNucFQ0bGpIcUYzVEpISE9H?=
 =?utf-8?B?VTI3RXpNK1hkNExJVlBiR0FZZ0F5YVRHblZ4KzF4MFk3VUZNclJkS1FIb2pN?=
 =?utf-8?B?Y0wyQ2ptZjRlajExazB3MEp3UFlHby9GVURyQm1tVnBZbDlnV2FtalI0UXJR?=
 =?utf-8?B?cnRvcEZpd0RvdjFwNlFBWnJ1Smt2bXZ6d3YwanJ4aUFDRmRNNXFmR1pBdHk2?=
 =?utf-8?B?YzhzbXFHWXZKb1hhWnlzNmFwMTNRZGczYTBRcjBHdkNpUzdKaG1CbVM2SmtB?=
 =?utf-8?B?emh2RmF5aUR5Y1hTWVlZVjFuaW0weUJOV2RYMDRHZk9PZngxOTd5VTM3N0Rr?=
 =?utf-8?B?YWc2aXRDT2FnVnFYY003aU93UnNEZTV6V0h5cU10TGZKMENhVC83VEJwMkN2?=
 =?utf-8?B?NDVsNTBJS3dNZXdadTQ0TVhPZko4R3VQaUdkYzZla2lEbUxMRzd5VVN0Vmdx?=
 =?utf-8?B?cU9GM2N4MjMvR1djSHdNMlZDUisyT2hML1FGaDRSV2FtTm5xWWZzZytRQ2lS?=
 =?utf-8?B?YS85ZU1KQjBKZmxqN0Vla1FxTFJ2dVJlbHRKdnBSWVErOFhjUi9MUkIyWSt6?=
 =?utf-8?B?SVJnSzRIblE0b0dCLy9KNjlFOE5WL2ZqSVN0bzJWQ2ZxMGN5eTRyZThEelZB?=
 =?utf-8?B?ajJPSnB3T3YrVzNmQllWSVhiMFhhUWlyeFp0RjlCZTFSNi8zZ1VUaGQxYnQz?=
 =?utf-8?B?dkppWEZsTW5aWE9QbGQ5Skt5OW9GN3RTR1RyZnZ0R2N3N2xGekc5WjU0NGt5?=
 =?utf-8?B?aTAzSEdvbnFRaDBicWtKc29CNThZNGs0Z2R0dFRXWXNPQnJ2TE5uSXZvT3BP?=
 =?utf-8?B?eDNYeHNleEpKR0dLQlBkM0ZSckcwMTFiSi9JY1A1QjNLVlR0QjdNVzF2ZXl1?=
 =?utf-8?B?TUM1dStuTkkrb0prUUEwUUgrM0FiSCtiSTA2b2tLb2R4R3l5QmNrYnNmU3R3?=
 =?utf-8?B?Q3lWNi9JaUZSVTNPS2dXY0diaTRRUVJ6Tzg5c3JoakZPUnpmNWJNejZvendH?=
 =?utf-8?B?aVk2V0IzNnAwenpibXZHU1c2WEpDMkd0NGlxTmlVUU5sd0w3VEcvQzZYREJa?=
 =?utf-8?B?R1ZHbjlXd25GN3lKRUVjRXhyZW9SRGNXMkVOT05FS1diR2sySjJqcGg0N2t1?=
 =?utf-8?B?cnVtN053d0oxZmJxR0VmTE1zdTFkcjlsczltZnVHbm9OcThpS1hwSWthaWk2?=
 =?utf-8?B?VHBVcGdxeENGN2xpZldWRUJkL3Q0ZlR3MU50ZmxOa2JiK25ONnZBUE9uN2Nx?=
 =?utf-8?B?WVZVcWNydDVZUkpVSTZtc1FMNFNvNG5JYkIwb3phTWpYTUJjOXViSmNlZ0dC?=
 =?utf-8?B?K1RaNDBETHJKNGJGWVlhcGVlcUQ3VEl2VWVraVFPUERoWjJZOVVYUDlaVkFs?=
 =?utf-8?B?NzQ5Lys2dCtRZHhSZzRwbzFkN2lVM1AyM3FFUG94T3duclMwdkdjU2FVL0N6?=
 =?utf-8?B?amdBdVdnV3A1TW5RS1BNdkhiRGVOM2IzSWJPTytUVVFac3JUakM2dkpMV1lC?=
 =?utf-8?B?YmV5QVpPQ2lQRXhqZDRLVExjVUxYSitaaFh0KzQyVmpWeWdoY3JBK2lVVGVR?=
 =?utf-8?B?YlRuTEpaNHQ1NTZIRW9aWEpab1c1dFVtSWczS0dRN25zZENBM3o5TmhheXpx?=
 =?utf-8?B?L0ZKc1g4eWRQOWgxeHN4dUc3MHRrMWM5T2srSmx3bHJCc0ljRzZ2cGRKNjZz?=
 =?utf-8?B?d1QyM2xnWkdjV05jOGg3SnhTSWt0Q0djNDBtU1plakMvejBpUGEydTc3eDM1?=
 =?utf-8?B?akNMRmNjMUNWcWNpaTRzYTlScmxuRkFLUENnWi9VVnhJaTdhcWdqUT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d17398e-5170-43f2-1f87-08df5a7b75d1
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:17:21.5479
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: enrd67FN8Q2FC/87D51IZeqp5xYKoZ/YXDXYXKKl6VK/3epX4HaYS3zButjFuwDwv4Pt8Yl+jsFxgVlCp5+DwA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR03MB7561
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_231728_858740_2E290FAB 
X-CRM114-Status: GOOD (  16.16  )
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

Ck9uIDEyLzEwLzIwMjYgNzo0MyBQTSwgc2FzaGlrby1ib3RAa2VybmVsLm9yZyB3cm90ZToKPiBU
aGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAx
IHBvdGVudGlhbAo+IGlzc3VlIHRvIGNvbnNpZGVyOgo+IC0gW01lZGl1bV0gY2xrOiBtZXNvbjog
YzM6IDEtZW50cnkgcHJlZGl2IHRhYmxlIHJlcG9ydHMgbj49MiBhcyAwIEh6IGFuZAo+ICAgIGRy
b3BzIG4+MQo+IC0tCj4KPiBjb21taXQgZWI2YTRkNjEwODg3MjcwOGMwMTc5MzJhZjFhMjg5ZWNm
ODI2ZDA5OAo+IEF1dGhvcjogSmlhbiBIdSA8amlhbi5odUBhbWxvZ2ljLmNvbT4KPgo+IGNsazog
bWVzb246IGMzOiBNb2RlbCB0aGUgUExMIHByZS1kaXZpZGVyIGFzIGEgZGl2aWRlciBjbG9jawo+
Cj4gVGhpcyBjb21taXQgcmVtb3ZlcyB0aGUgZGVkaWNhdGVkIG4gcGFyYW1ldGVyIGZyb20gdGhl
IEMzIEdQMCwgSElGSSwgYW5kCj4gTUNMSyBQTEwgRENPcyBhbmQgbW9kZWxzIGVhY2ggcHJlLWRp
dmlkZXIgYXMgYSBzZXBhcmF0ZSBkaXZpZGVyIGNsb2NrLgo+Cj4+IGRpZmYgLS1naXQgYS9kcml2
ZXJzL2Nsay9tZXNvbi9jMy1wbGwuYyBiL2RyaXZlcnMvY2xrL21lc29uL2MzLXBsbC5jCj4+IGlu
ZGV4IGRkMDQ3ZDE3NDg4YzEuLmQxZjUzZjFjN2M5ODEgMTAwNjQ0Cj4+IC0tLSBhL2RyaXZlcnMv
Y2xrL21lc29uL2MzLXBsbC5jCj4+ICsrKyBiL2RyaXZlcnMvY2xrL21lc29uL2MzLXBsbC5jCj4+
IEBAIC0yMzAsNiArMjMwLDMwIEBAIHN0YXRpYyBzdHJ1Y3QgY2xrX3JlZ21hcCBjM19mY2xrX2Rp
djcgPSB7Cj4+ICAgICAgICB9LAo+PiAgIH07Cj4+Cj4+ICsvKiBGb3JjZSB0aGUgcHJlLWRpdmlk
ZXIgYXQgMSB0byBtaW5pbWl6ZSBQTEwgaml0dGVyICovCj4+ICtzdGF0aWMgY29uc3Qgc3RydWN0
IGNsa19kaXZfdGFibGUgYzNfcGxsX3ByZWRpdl9kaXZfdGFibGVbXSA9IHsKPj4gKyAgICAgeyAu
dmFsID0gMSwgLmRpdiA9IDEgfSwKPj4gKyAgICAgeyAvKiBzZW50aW5lbCAqLyB9Cj4+ICt9Owo+
PiArCj4+ICtzdGF0aWMgc3RydWN0IGNsa19yZWdtYXAgYzNfZ3AwX3ByZWRpdiA9IHsKPj4gKyAg
ICAgLmRhdGEgPSAmKHN0cnVjdCBjbGtfcmVnbWFwX2Rpdl9kYXRhKSB7Cj4+ICsgICAgICAgICAg
ICAgLm9mZnNldCA9IEFOQUNUUkxfR1AwUExMX0NUUkwwLAo+PiArICAgICAgICAgICAgIC5zaGlm
dCAgPSAxMCwKPj4gKyAgICAgICAgICAgICAud2lkdGggID0gNSwKPj4gKyAgICAgICAgICAgICAu
dGFibGUgID0gYzNfcGxsX3ByZWRpdl9kaXZfdGFibGUsCj4+ICsgICAgICAgICAgICAgLmZsYWdz
ID0gQ0xLX0RJVklERVJfSU5WQUxJRF9aRVJPLAo+PiArICAgICB9LAo+PiArICAgICAuaHcuaW5p
dCA9ICYoc3RydWN0IGNsa19pbml0X2RhdGEpIHsKPj4gKyAgICAgICAgICAgICAubmFtZSA9ICJn
cDBfcHJlZGl2IiwKPj4gKyAgICAgICAgICAgICAub3BzID0gJmNsa19yZWdtYXBfZGl2aWRlcl9v
cHMsCj4+ICsgICAgICAgICAgICAgLnBhcmVudF9kYXRhID0gJihjb25zdCBzdHJ1Y3QgY2xrX3Bh
cmVudF9kYXRhKSB7Cj4+ICsgICAgICAgICAgICAgICAgICAgICAuZndfbmFtZSA9ICJ0b3AiLAo+
PiArICAgICAgICAgICAgIH0sCj4+ICsgICAgICAgICAgICAgLm51bV9wYXJlbnRzID0gMSwKPj4g
KyAgICAgfSwKPj4gK307Cj4gW1NldmVyaXR5OiBNZWRpdW1dCj4gQ2FuIGMzX3BsbF9wcmVkaXZf
ZGl2X3RhYmxlIHdpdGggQ0xLX0RJVklERVJfSU5WQUxJRF9aRVJPIGNhdXNlIHZhbGlkCj4gaGFy
ZHdhcmUgcHJlLWRpdmlkZXIgdmFsdWVzIHRvIGJlIHJlcG9ydGVkIGFzIDAgSHo/Cj4KPiBJbiBk
aXZpZGVyX3JlY2FsY19yYXRlKCksIF9nZXRfdGFibGVfZGl2KCkgcmV0dXJucyAwIGZvciBhbnkg
cmVnaXN0ZXIgdmFsdWUKPiBhYnNlbnQgZnJvbSBjM19wbGxfcHJlZGl2X2Rpdl90YWJsZSwgbm90
IG9ubHkgMC4gIElmIHRoZSBib290bG9hZGVyIGxlYXZlcwo+IG4gaW4gMi4uMzEgb24gYzNfZ3Aw
X3ByZWRpdiwgYzNfaGlmaV9wcmVkaXYsIG9yIGMzX21jbGtfcHJlZGl2LCB0aGUgUExMCj4gcmVw
b3J0cyAwIEh6IHVudGlsIGNsa19zZXRfcmF0ZSgpIHJld3JpdGVzIGl0IHRvIDEuCj4KPiBQcmV2
aW91c2x5LCBtZXNvbl9jbGtfcGxsX3JlY2FsY19yYXRlKCkgcmV0dXJuZWQgMCBvbmx5IHdoZW4g
biA9PSAwLgo+IEZvcmNpbmcgdGhlIHByZS1kaXZpZGVyIHRvIDEgYWxzbyBkcm9wcyBwcmV2aW91
c2x5IHJlYWNoYWJsZSBuID0gMiBhbmQKPiBuID0gMyByYXRpb3Mgb24gdGhlIGludGVnZXItb25s
eSBjM19tY2xrX3BsbF9kY28gKHdoaWNoIGhhcyBubyBmcmFjdGlvbmFsCj4gZGl2aWRlciksIGEg
YmVoYXZpb3JhbCBjaGFuZ2Ugbm90IG1lbnRpb25lZCBpbiB0aGUgY29tbWl0IG1lc3NhZ2UuCgoK
VGhlIGJvb3Rsb2FkZXIgYW5kIHRoZSBrZXJuZWwgcGxsIGZvbGxvdyB0aGUgc2FtZSBydWxlOiB0
aGUgdmFsaWQgdmFsdWUgCmZvciBOIGlzIGZpeGVkIGF0IDEuCgpJIG1lbnRpb25lZCBpbiB0aGUg
Y292ZXIgbGV0dGVyIHRoYXQgZm9yIG1vc3QgUExMcywgTj0xLgoKPiAtLQo+IFNhc2hpa28gQUkg
cmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxMC1tZXNvbl9y
ZWZhY3Rvcl9uLXY0LTAtYzljODA4YjRhN2FkQGFtbG9naWMuY29tP3BhcnQ9NwoKLS0KCkppYW4K
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1h
bWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
