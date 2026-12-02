Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C1EA606A31A
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 09:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lStO5DtD;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=QClijkW+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=s+XHX6hIbdA4Ad4cdX7hInKxj8KjkwVjof96bXx+JA0=; b=lStO5DtDzrp+g4gRdzVfH+1SDE
	53rlgfI09SVrAmWKUH16UUspFI2XLbfpjX4Tc9BvSJI8fh1wZbVSu2UxI4V31ae6IwG8EECRxbwqd
	nY7TwsI94FjTBQoqEuNXSnqnFNVmxI2lD0nboNn/+F1V6HKLl2HFqCR32N8YPjHSD5rnwTFwGNDQs
	cNcYlcde0au0acrTJqS98ngcAid5FJ2fJ7t7ZgrTt17AN24RMOVwx1hXINI5P7LRU20QEpq6ywTI/
	AFQNzSrwftK8T7qbUGBwYlsokoIfJI+R+PLXrq+szr2t9Q3J+DuAkRBUY46tC/oOJyQyACoBPoWaS
	d1mSzswQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgV8-0000000Anck-1G4X;
	Wed, 02 Dec 2026 09:19:46 +0000
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgV4-0000000AnbF-2Q5K
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 09:19:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fm19bq7vN5EniVdniI0QIBgjW/ithBjFn3wbvVcZXw5qC1OrogncltzByUYhMfEhN0wFZIFEqUA5Mh9Vpq4i+pd8pTYiuxeKvo2lLTRB1OU4Pnwg0Th3KEibk7b1pUwZRPmbdyJ52YcfK3Z/B9u8SvBbpMPwlHSombubVAWtDgRSzQub2fcLfmYAOsx1RtjJrSMo2i6sp/7zCrA+lkbj8CqFw0oWfKDRkias756URFtMXqLZNZE+5l2SzzmfRGd8hWbFoWD7io0UneAS89kIE9A3IbibiYsypSzVsDqux2ZZOf1V9lSS9ecF4jYOilzgPV64HltSckVjj1w3AZjnwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YK5zBWr+rJ7aZOcSE8lUVzk3sZxeG1rWmOP+7EyqzsQ=;
 b=RkTASXFSBCrQLs1dciNRWJ1iRhmS9tsCnYDDlpFzkK75GOXbI5WrxY1oZc3OOdD4s7M3IxVob4oXi4Je9jqto/nmAm27frYqnZsHZGHf+Rjjxs4cPmlfjurnZDwkU/kwtrWXc3Lovd8Xn+sC1BQg1P/2+Ky75e1rJKgtwyFyENB4QayH/wE8Ip2j8jkzwbp8J8zXzzlurfWlyUirS5tH+IYuPmyDdOINsptijyH49GinJXI7nS/bKM5FsJKzVbUcR2ggxJQofNNRLaWag9XTKI756hTL3iT/2JBEOhvMgrBoqkBCDBKfb0Im8IKY1wYlE2hbFNFFrjM8BuppXINkcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YK5zBWr+rJ7aZOcSE8lUVzk3sZxeG1rWmOP+7EyqzsQ=;
 b=QClijkW+97NTgLErrCDXX6AYe7QpRxk+okUCWRmQIpq18PZZ4XROilNYcxqN2KAtYS4KmE426PS6t0Lm8VuakojVEITsEUkMYOegiAtj5FCHh2mtG0r9A4WZ5sWdck3XtluVgDchthg6ENxFcFYZtN5un6L7xRoQ82KruV1wkJtYPEKPBG4g/vC5kGr2y4JDMVJ9GhvxtlPCQ0liX+svhXziErtXgPPMOr3GcjRvQ4YfADkdwP2/ObzZPb+ijFx7+EZFZQ1Q6FPi7fTC/jkTM8c9eGFJJkBontFQlmczn8C8i1g+z1B0/4MKuDLL3fKy+lmzcGVV/Oubq9dWn21MzA==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by KU2PPF5FB3746AA.apcprd03.prod.outlook.com with HTTP via P2P; Wed, 2 Dec
 2026 09:19:32 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%3]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 09:19:32 +0000
Message-ID: <77c5295f-f5f9-4b43-b4ab-265300d0897a@amlogic.com>
Date: Wed, 2 Dec 2026 17:19:31 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC RFT v3 07/13] clk: meson: gxbb: Model the PLL
 pre-divider as a divider clock
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-7-f85a4460fd80@amlogic.com>
 <sashiko-outbox-242942@kernel.org>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <sashiko-outbox-242942@kernel.org>
X-ClientProxiedBy: SG2P153CA0027.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::14)
 To KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|KU2PPF5FB3746AA:EE_
X-MS-PublicTrafficType: Email
client-request-id: 64fa87df-80f9-4be0-869f-4add3cf18acf
request-id: 9f18f7e0-a7ae-43d2-e192-08df50556008
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: 5kKylCZmMv62LrR4HEEf2LVJtQXqRUo0RIXxKAj+mbwERRBmembbuIXng3873Z2UFwk7/eZO1e31NaVYyyVPjxRVHshvsvCitIkvXg54287trERxTolQs8Ru4v0xLg5KYrC12e0ajzjDPeTiXmwIQO1KUBbzHeGEQ/64EY5Iq6BZ/8t7vNmju+RL7ii+xngo99B4dvOyIqvD4NRZCZknflun3sJ+mZLsH1S6G9O60j0Q6WNhx5RBPBDh9xyhb0vYQEvJ9ZbUcQclqePC44sucN7UG2Xhrq3OJiphI4KOQ620fZLABO5inBJYlt0liIbYDpFh6+YJu8F2JsrHyt2CjcURlEkXRtz5QQNTc9zePQ0VVtPcSrUft4MXPHs0cTACpyXSU9sgQZ4AUTgKWXqSNVBOYVc+qLnTQCL2ywBhumIpLlezPsyiUpoLJ1hKPBEOHbkrlB7ltGNzcs+6GlKfjc2aiUhPDpulbPaKyyP3WdnBWjUxYZ9byF3ceFDOAsUeFzofg1lC47FLNVjvG+2rsRpZBNxBgqFUenyYfbCpvt2jCj85kM+r47kemJ/ZZguwCkTwCzsh+VaiwK8KdcHolt9gWYTv9ZikwXyObRjrLVw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Njk3Nnd6aFFTckM5QysyUlBicVIxUFpxZjJQaTFOS3V0K01uUkk5aU90WHUy?=
 =?utf-8?B?NWRqRzRSeDFxYWZ0Q2hRalB3VHIycTZmOUFmVFBWdjRTZzl6VzNjS1BHTmVw?=
 =?utf-8?B?eVIwMVJaT1ZocldIeDVaZTlvKyt3RUVlNUVYQkg2WnJZbjQvR3VzRitKVUZN?=
 =?utf-8?B?bkRocW1vUVpRaTF0N3R5Qk1kTzVoc0U2bmhOdUlkUURXZUNjSVhESWJ4d2Ja?=
 =?utf-8?B?ZGNLRzMvODBXQ0pkRXVCeVp2MmJwVXB5VjJLOFVrK09ZVGZHS0pSd1pLZ1RM?=
 =?utf-8?B?NDFkZmtUQXVGeWYwcUNNdUI0N0Q0Wk1hQ1hoOUg5ZUdXSEsyTS9XaHF1NE5q?=
 =?utf-8?B?RUwrV2pOL1l4M3F3ZjFUdjBjbTNVdG80QnUzVUZmQ295NmNlbFNFU3ZFUVlW?=
 =?utf-8?B?QmNNMWNwOUozN0dqbEFZbnQ2UkN5UWYvWkwxcVNrdUdvZzZCMXJtODlIMTdi?=
 =?utf-8?B?MXplTS9ZLy9zTjIzaFl2bWcva3NXWDJzTU85RFREMmgvQjl5WWVwY1R6d1l1?=
 =?utf-8?B?V3hINTducTdoSnFHSlYybkZwK1IzVmxJK2c3dStiM0JWYTVKbjROOHUwTXJu?=
 =?utf-8?B?N3hBNmhjUDl3KzFXUXE4ZWEvY0EwY21NYlhLRldRTEtLTjNnaDY0OWw2emZ6?=
 =?utf-8?B?KzZleUEzTlM1TnJMNzRrdEREV0VDbjltMC91REgrTW1jQzk3dm42UVYyMXBJ?=
 =?utf-8?B?NGs5Ym95Uy9kb1VOR1dNdzZ5TUhKVzM4WUxheG0ySXRjV2oxRWMxZ05mYndQ?=
 =?utf-8?B?QkRIc24rRmhFWUF5MFhFaDliVXkzUWJTcDhDRnpBdUhsRTBBdCtmV1Z6UVpj?=
 =?utf-8?B?N0s1b0NMVy9lWTRDWXRRK2Z0Qmp2LzMrcW4rOHF3QXlDdVQ2TXpPeG9ieVEv?=
 =?utf-8?B?ZGJyUjZDQ0oxVGsvNFBOci9veGdWUTRWbFhrSTQvcjJ4Q21Ud29TY216c2ZG?=
 =?utf-8?B?VnlleHVDNXRLeTMxQitpd0RUV0ZTUTJMSnByb254ZkdwYXFvU0t1ZEdra0Z5?=
 =?utf-8?B?MW1DQUhZWC9oR0gyVzhWajV6UzZBN3VPc1E2WHZaYTB1OGVXMzhzRjQrNFVW?=
 =?utf-8?B?NnBBZHdqUWhXL3lSNnRBWlVLc1dYWWhlK3BHOHA1eTZuMW1zR0ZGS1NKbE9m?=
 =?utf-8?B?SC9mNlI4RnhpdmNKL3ZNZjZVWDZvQzVEektubEdtbkV5KzdWMlNrdGRKbHFo?=
 =?utf-8?B?eDV3MlZDYjZIemhlMFR1UVgzMytVM1Y4dkVwUG5wY1JYcEw0dU5ScGtNdnQr?=
 =?utf-8?B?T3Y5VjFQUjBwSzgwODBGWVduUXhTc1dTcEpmQWN6bGtkZ0lxaTBaN3NqTitE?=
 =?utf-8?B?VEkrWklVNDI0aEwzZGhkWWNQRVk0YUtTYm1ybmVZOU51NElrdlV2dzB3ZWZC?=
 =?utf-8?B?eDE0cndhYzBkYmZ3V0VHSzVsemNaMjloSUE5ajdzckh0NnRYTnI2MU1uMEtt?=
 =?utf-8?B?U1RXaFhma2QyKzZOanRLUFdmUE15aDNDQnhsd1hJT0haTXFVMnlZdXh5eEpL?=
 =?utf-8?B?MFVlWVpWaVNEME9vc3BxeDVpc1JPa0hJUDgzMmhkRnVvUlFKSHdWb1JLK2Np?=
 =?utf-8?B?dlBGRVVuRTQ5Rnd6MDJzSDltZDUwblUxN2NjT3NTbUVHNnNnZTNLMDRQSmtx?=
 =?utf-8?B?VE9HSFJlRDFOVlJ1TW9Bako5NTJsT1VDbFdyT0RhQzhCVGV4U2dMaFF5Nk9a?=
 =?utf-8?B?U1FwcVhCbzBzTHdVZGlXTHRLWFBGQ3FzUjlTRjcwbnRLZ2lqOTRkbjZjakM1?=
 =?utf-8?B?dnVMUks5R2Z4d25LbFFwR2tjQkdVSEVRMG4yOVdOb0FROEJPOHQyVDdqeUto?=
 =?utf-8?B?YUhZMnRFSVFsdjFzNkJ6VHcxemF0cDRhTFd0eUdDRlZSNkM2RVZsUDF1Y2VF?=
 =?utf-8?B?ZElia2FzdDhId3RHU05XL05XMEJuK2svWFNKcmdHZWZsbmNnZ3V6dGcyYy9n?=
 =?utf-8?B?SzY5SVhDcFFETnduQkhYUUNEWFdRdmo0S0QyOERCc2hwdmRNcFNHSi9RNSth?=
 =?utf-8?B?L09JaWhhNnRUYVNINUFFcDlFK0dqK2NWSk1LTnhObHIvTjd3cGJCOU1VR05S?=
 =?utf-8?B?TnhyQ2MxTnRjTUViblBUcnFPMmlVbm9FcllmTFdpQjBWRStCMUM4V2RCK3I2?=
 =?utf-8?B?NSs2VExyNm4zNzhUbXBlald1ZDMxZ1JZTWc4TXNYcDYvSWU5VmhFMWdmWU8x?=
 =?utf-8?B?L0ZwN3lNY1FBT3hRbnJKemI3WksrVS9QK1NlZ2I3cXF6VEtuc1JhTVFKYU91?=
 =?utf-8?B?cDArNDd6d0lwMGpJRGVEZ0VBYlBUVDdsaDF6aXAveGxJSE16Y0RYWUg1RVJZ?=
 =?utf-8?B?U2I1ZG5LZ1ZmZ01Qc3BSU1NvSGFzT0prcmVGRS9BVVhaayt5K09nQT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f18f7e0-a7ae-43d2-e192-08df50556008
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:19:32.4718
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Tfrc8zScRzHrycI7FWQRz5cYe2rh2zv3jgIZSuzSheen1oL80cnfKGtMETyE+IWepyMF6cVzpjEC0gk5rlW4xw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KU2PPF5FB3746AA
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_011942_635328_708DEFDB 
X-CRM114-Status: GOOD (  17.24  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ck9uIDEyLzEvMjAyNiA1OjE2IFBNLCBzYXNoaWtvLWJvdEBrZXJuZWwub3JnIHdyb3RlOgo+IFRo
YW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2aWV3IGZvdW5kIDIg
cG90ZW50aWFsCj4gaXNzdWVzIHRvIGNvbnNpZGVyOgo+IC0gW0hpZ2hdIGNsazogbWVzb246IGd4
YmI6IGFjY2lkZW50YWwgcmV2ZXJ0IG9mIGd4YmJfY3RzX2VuY3Bfc2VsIG11eAo+ICAgIHNoaWZ0
IHRvIDIwCj4gLSBbTWVkaXVtXSBjbGs6IG1lc29uOiBneGJiOiBtaXNzaW5nIHplcm8tZGl2aXNv
ciBmbGFnIG9uIGd4YmIgYW5kIGd4bAo+ICAgIGhkbWlfcHJlZGl2Cj4gLS0KPgo+IGNvbW1pdCAz
ZWEyNDAzOGU0MTg1ZDU5MjYxYTA4NjUxNTYzN2UzNWUwZmNiMWVhCj4gQXV0aG9yOiBKaWFuIEh1
IDxqaWFuLmh1QGFtbG9naWMuY29tPgo+Cj4gY2xrOiBtZXNvbjogZ3hiYjogTW9kZWwgdGhlIFBM
TCBwcmUtZGl2aWRlciBhcyBhIGRpdmlkZXIgY2xvY2sKPgo+IFRoaXMgY29tbWl0IG1vZGVscyB0
aGUgR1hCQiBhbmQgR1hMIFBMTCBwcmUtZGl2aWRlcnMgYXMgc2VwYXJhdGUgZGl2aWRlcgo+IGNs
b2NrcyBwYXJlbnRpbmcgdGhlIERDT3MgYW5kIHJlcGxhY2VzIHRoZSBHUDAgUExMIHBhcmFtZXRl
ciB0YWJsZXMgd2l0aAo+IG11bHRpcGxpZXIgcmFuZ2VzLgo+Cj4+IGRpZmYgLS1naXQgYS9kcml2
ZXJzL2Nsay9tZXNvbi9neGJiLmMgYi9kcml2ZXJzL2Nsay9tZXNvbi9neGJiLmMKPj4gaW5kZXgg
MmQ1MTI4YzBiZjllNi4uYjczNTA3ODhiNzNlZCAxMDA2NDQKPj4gLS0tIGEvZHJpdmVycy9jbGsv
bWVzb24vZ3hiYi5jCj4+ICsrKyBiL2RyaXZlcnMvY2xrL21lc29uL2d4YmIuYwo+IFsgLi4uIF0K
Pj4gQEAgLTE5Miw2ICsyMTAsMjggQEAgc3RhdGljIHN0cnVjdCBjbGtfZml4ZWRfZmFjdG9yIGd4
YmJfaGRtaV9wbGxfcHJlX211bHQgPSB7Cj4+ICAgICAgICB9LAo+PiAgIH07Cj4+Cj4+ICtzdGF0
aWMgc3RydWN0IGNsa19yZWdtYXAgZ3hiYl9oZG1pX3ByZWRpdiA9IHsKPj4gKyAgICAgLmRhdGEg
PSAmKHN0cnVjdCBjbGtfcmVnbWFwX2Rpdl9kYXRhKXsKPj4gKyAgICAgICAgICAgICAub2Zmc2V0
ID0gSEhJX0hETUlfUExMX0NOVEwsCj4+ICsgICAgICAgICAgICAgLnNoaWZ0ICA9IDksCj4+ICsg
ICAgICAgICAgICAgLndpZHRoICA9IDUsCj4+ICsgICAgICAgICAgICAgLmZsYWdzICA9IENMS19E
SVZJREVSX09ORV9CQVNFRCwKPj4gKyAgICAgfSwKPj4gKyAgICAgLmh3LmluaXQgPSAmKHN0cnVj
dCBjbGtfaW5pdF9kYXRhKXsKPj4gKyAgICAgICAgICAgICAubmFtZSA9ICJoZG1pX3ByZWRpdiIs
Cj4+ICsgICAgICAgICAgICAgLm9wcyA9ICZjbGtfcmVnbWFwX2RpdmlkZXJfcm9fb3BzLAo+PiAr
ICAgICAgICAgICAgIC5wYXJlbnRfaHdzID0gKGNvbnN0IHN0cnVjdCBjbGtfaHcgKltdKSB7Cj4+
ICsgICAgICAgICAgICAgICAgICAgICAmZ3hiYl9oZG1pX3BsbF9wcmVfbXVsdC5odwo+PiArICAg
ICAgICAgICAgIH0sCj4+ICsgICAgICAgICAgICAgLm51bV9wYXJlbnRzID0gMSwKPj4gKyAgICAg
ICAgICAgICAvKgo+PiArICAgICAgICAgICAgICAqIERpc3BsYXkgZGlyZWN0bHkgaGFuZGxlIGhk
bWkgcGxsIHJlZ2lzdGVycyBBVE0sIHdlIG5lZWQKPj4gKyAgICAgICAgICAgICAgKiBOT0NBQ0hF
IHRvIGtlZXAgb3VyIHZpZXcgb2YgdGhlIGNsb2NrIGFzIGFjY3VyYXRlIGFzIHBvc3NpYmxlCj4+
ICsgICAgICAgICAgICAgICovCj4+ICsgICAgICAgICAgICAgLmZsYWdzID0gQ0xLX0dFVF9SQVRF
X05PQ0FDSEUsCj4+ICsgICAgIH0sCj4+ICt9Owo+IFsgLi4uIF0KPj4gQEAgLTIyOSw3ICsyNjQs
MjkgQEAgc3RhdGljIHN0cnVjdCBjbGtfcmVnbWFwIGd4YmJfaGRtaV9wbGxfZGNvID0gewo+PiAg
ICAgICAgICAgICAgICAubmFtZSA9ICJoZG1pX3BsbF9kY28iLAo+PiAgICAgICAgICAgICAgICAu
b3BzID0gJm1lc29uX2Nsa19wbGxfcm9fb3BzLAo+PiAgICAgICAgICAgICAgICAucGFyZW50X2h3
cyA9IChjb25zdCBzdHJ1Y3QgY2xrX2h3ICpbXSkgewo+PiAtICAgICAgICAgICAgICAgICAgICAg
Jmd4YmJfaGRtaV9wbGxfcHJlX211bHQuaHcKPj4gKyAgICAgICAgICAgICAgICAgICAgICZneGJi
X2hkbWlfcHJlZGl2Lmh3Cj4+ICsgICAgICAgICAgICAgfSwKPj4gKyAgICAgICAgICAgICAubnVt
X3BhcmVudHMgPSAxLAo+PiArICAgICAgICAgICAgIC8qCj4+ICsgICAgICAgICAgICAgICogRGlz
cGxheSBkaXJlY3RseSBoYW5kbGUgaGRtaSBwbGwgcmVnaXN0ZXJzIEFUTSwgd2UgbmVlZAo+PiAr
ICAgICAgICAgICAgICAqIE5PQ0FDSEUgdG8ga2VlcCBvdXIgdmlldyBvZiB0aGUgY2xvY2sgYXMg
YWNjdXJhdGUgYXMgcG9zc2libGUKPj4gKyAgICAgICAgICAgICAgKi8KPj4gKyAgICAgICAgICAg
ICAuZmxhZ3MgPSBDTEtfR0VUX1JBVEVfTk9DQUNIRSwKPj4gKyAgICAgfSwKPj4gK307Cj4+ICsK
Pj4gK3N0YXRpYyBzdHJ1Y3QgY2xrX3JlZ21hcCBneGxfaGRtaV9wcmVkaXYgPSB7Cj4+ICsgICAg
IC5kYXRhID0gJihzdHJ1Y3QgY2xrX3JlZ21hcF9kaXZfZGF0YSl7Cj4+ICsgICAgICAgICAgICAg
Lm9mZnNldCA9IEhISV9IRE1JX1BMTF9DTlRMLAo+PiArICAgICAgICAgICAgIC5zaGlmdCAgPSA5
LAo+PiArICAgICAgICAgICAgIC53aWR0aCAgPSA1LAo+PiArICAgICAgICAgICAgIC5mbGFncyAg
PSBDTEtfRElWSURFUl9PTkVfQkFTRUQsCj4+ICsgICAgIH0sCj4gW1NldmVyaXR5OiBNZWRpdW1d
Cj4gU2hvdWxkIGd4YmJfaGRtaV9wcmVkaXYgYW5kIGd4bF9oZG1pX3ByZWRpdiBhbHNvIHNldAo+
IENMS19ESVZJREVSX0lOVkFMSURfWkVSTz8KPgo+IFByZXZpb3VzbHksIG1lc29uX2Nsa19wbGxf
cmVjYWxjX3JhdGUoKSByZXR1cm5lZCAwIHdoZW4gdGhlIHByZS1kaXZpZGVyIG4KPiBmaWVsZCBy
ZWFkIDAuICBXaXRoIG9ubHkgQ0xLX0RJVklERVJfT05FX0JBU0VELCBpZiBISElfSERNSV9QTExf
Q05UTFsxMzo5XQo+IGlzIDAgYXQgYm9vdCBiZWZvcmUgdGhlIGRpc3BsYXkgZHJpdmVyIGluaXRp
YWxpemVzIHRoZSBIRE1JIFBMTCwKPiBkaXZpZGVyX3JlY2FsY19yYXRlKCkgdHJpZ2dlcnMgYSBX
QVJOKCkgZHVyaW5nIGNsb2NrIHJlZ2lzdHJhdGlvbiBhbmQKPiByZXR1cm5zIHRoZSBwYXJlbnQg
cmF0ZSBpbnN0ZWFkIG9mIDAgSHouCgoKVW5saWtlIEcxMkEsIHRoZSBIRE1JIFBMTCBvbiBHWEwg
YW5kIEdYQkIgaXMgcHJlLWluaXRpYWxpemVkIGJ5IGZpcm13YXJlLgpUaGUgZGl2aWRlciByZWdp
c3RlciByZWFkcyBiYWNrIGFzIDEgcmF0aGVyIHRoYW4gMCBhdCBjbG9jayByZWdpc3RyYXRpb24g
CnRpbWUsCnNvIHdlIGRvIG5vdCBuZWVkIGBDTEtfRElWSURFUl9JTlZBTElEX1pFUk9gIGFuZCBu
byBXQVJOIHdpbGwgYmUgdHJpZ2dlcmVkLgoKCkkgd2lsbCBhZGQgY29tbWVudCBmb3IgaGRtaV9w
cmVkaXYgaW4gdjMuCgo+Cj4gWyAuLi4gXQo+Cj4+IEBAIC0yMzcxLDcgKzI0MTksNyBAQCBzdGF0
aWMgc3RydWN0IGNsa19yZWdtYXAgZ3hiYl9jdHNfZW5jcF9zZWwgPSB7Cj4+ICAgICAgICAuZGF0
YSA9ICYoc3RydWN0IGNsa19yZWdtYXBfbXV4X2RhdGEpewo+PiAgICAgICAgICAgICAgICAub2Zm
c2V0ID0gSEhJX1ZJRF9DTEtfRElWLAo+PiAgICAgICAgICAgICAgICAubWFzayA9IDB4ZiwKPj4g
LSAgICAgICAgICAgICAuc2hpZnQgPSAyNCwKPj4gKyAgICAgICAgICAgICAuc2hpZnQgPSAyMCwK
Pj4gICAgICAgICAgICAgICAgLnRhYmxlID0gZ3hiYl9jdHNfcGFyZW50c192YWxfdGFibGUsCj4+
ICAgICAgICB9LAo+PiAgICAgICAgLmh3LmluaXQgPSAmKHN0cnVjdCBjbGtfaW5pdF9kYXRhKXsK
PiBbU2V2ZXJpdHk6IEhpZ2hdCj4gV2FzIHRoaXMgY2hhbmdlIHRvIGd4YmJfY3RzX2VuY3Bfc2Vs
LmRhdGEuc2hpZnQgYWNjaWRlbnRhbD8KPgo+IEl0IHJldmVydHMgZWJmZmQ5ZmZhYzJjICgiY2xr
OiBtZXNvbjogZ3hiYjogZml4IEVOQ1AgY2xvY2sgc2VsZWN0aW9uIiksCj4gY2F1c2luZyBjdHNf
ZW5jcF9zZWwgdG8gYWNjZXNzIHRoZSBFTkNUIGNsb2NrIHNlbGVjdG9yIGF0IGJpdHMgWzIzOjIw
XSBvZgo+IEhISV9WSURfQ0xLX0RJViBpbnN0ZWFkIG9mIHRoZSBFTkNQIGNsb2NrIHNlbGVjdG9y
IGF0IGJpdHMgWzI3OjI0XS4KCgpPaywgSSB3aWxsIHJlc3RvcmUgaXQuCgo+IC0tCj4gU2FzaGlr
byBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjAxLW1l
c29uX3JlZmFjdG9yX24tdjMtMC1mODVhNDQ2MGZkODBAYW1sb2dpYy5jb20/cGFydD03CgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2lj
IG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
