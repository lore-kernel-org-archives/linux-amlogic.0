Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96710606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 08:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GYmUOYfm;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=lPVZ8skX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ExbPzAXCrSWgzRohAITaI8qEU2pLj4UqUpsucn45LJo=; b=GYmUOYfmUjHO4SX/rkedwjdJAi
	By5FiE9r4jSYeW/OhQibbnee1p5xESSFh3pOKTOBlDZ4zHYGqJ/PjVwktJTljOVK+wsd2tyUuX3TY
	h22XXbT4cqE8SPBWkOzwCk7LwoMkmq49WWE7yf3BlIPuXAC/ME9wHVmxbSX+3KeUQ8t6o3tyxexqh
	z0PZkuzcFnmxwA0JYtd4wmyPdAs5cjMIxGfA5dd0PYTfczEJLZ5a6P/hGlhb3dv64uQ+IXkQRo57o
	8YwG9LnULeN4jkhQgqrxYHWo26AvG+cD6YrbDoHGBO8LefQGGi+k7D1xW/3KI0gbIiY6knOkwN4ts
	WOFDoelQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOGe-00000009xAT-2IuH;
	Tue, 15 Dec 2026 08:52:16 +0000
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOGb-00000009x9T-3VBC
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 08:52:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LsP6JJwQJcdc3tYGx28ssQjGNVyUAAUkIFnudp+QP+u3FjLTeWSHBYA6ai9WC7Z4Srq8Stk8sU/MLqVVfq7PLLDJXi7KYSKU6rSvCBrVrg9X49H/kVfQ+RyLh4ZoX7pLgEAHcwqLjQ+TFeywXeexeb/chZjGy3FUaYQsrCEGDMHU9iAco+mks5wK5D/tA1YH8EzXn5DNSV9o2XiHzuTmc1FZybf9wkle5OK7mW85hUgcLu0APX6I0I8Kz46+OjM8oeZNoaf7tTtJ9MKGgM+/MxMy+1lovyE1CgwMwg/n2DFcMTk2E4MMwDMuI/U3RBmP0FeRBlVFNGX7/XY6k5Rw+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lbjmDOrHPhW9079I9MWm7BnDxqVSfM4BWbTlQaP8R0E=;
 b=ASm518+Ib55vit52oeH123zQ4tP9PGzvDt4fHy7+l4wW0Sb1oT/Op0eOhOy64tyHOKaLxGHQrhpWPDXfuTez7rZPS+x1LD2OzdpVhM83ktvhf2ZHaX15Kr1iOOX3Doa2siqTM9A77MDw6/Dvgo1aw8odLB4YK1j/OF/ZvAjf7ksh3sVuAzCqIpTqwi13GmVw3MfOUsEkYyhRXwBMbt2PND38mRT1G8nMWOg28/0r+JKGl5qXLPxlFoyUQq9UVJJG71jLMoSpka4A4y1Wmmwx7BJHUn5Gz2fSl308mjdV7xJiUxDFdIB3PDe7piRXnJHpqW2OwtwU0OgF4lksB4Fi3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lbjmDOrHPhW9079I9MWm7BnDxqVSfM4BWbTlQaP8R0E=;
 b=lPVZ8skXMhDPLPkp/DPTayxI+IWTsae9nq9T67blK3YZ+cT4Eb+S5T2gEj3NiDRGQpy8NiEH8ktf6BhvLZ3Uo3IKW7A5qSehHmq9TBcMaxSDFPQU1cjaNxUGDhW/nsZql0HlmFv5KGhsHTQydilvKh20CfbyoUndDilmK4MfDQzjT8ZJ0+GoVpHC+OaINQK9Rc5F5Jst+ef8voohsgqzafuDDeCjEKCrmZPrJhrN+wq+CE5oQGTn5bKUeOsUvTgPB9yDfPwPJPpAoQbXgDc4ZRFEkvDH7yJ9eAi5nOTiwOISnHVF+Jhh7LWpJNS/w74l3H7qadOvE6VYqLAT4nRO1w==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by SG2PR03MB6586.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 08:52:07 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 08:52:07 +0000
Message-ID: <b824def1-386b-4510-a6ff-a76857b65baf@amlogic.com>
Date: Tue, 15 Dec 2026 16:52:04 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFT v4 09/14] clk: meson: g12a: Model the PLL pre-divider
 as a divider clock
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-9-c9c808b4a7ad@amlogic.com>
 <sashiko-outbox-260945@kernel.org>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <sashiko-outbox-260945@kernel.org>
X-ClientProxiedBy: SL2P216CA0165.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:1b::15) To KL1PR03MB7149.apcprd03.prod.outlook.com
 (2603:1096:820:ca::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|SG2PR03MB6586:EE_
X-MS-PublicTrafficType: Email
client-request-id: e5c95e3f-493d-416c-bb56-0dc48e05333b
request-id: a491b613-b9ec-4c56-35f3-08df5a88b298
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|56012099006|11063799006|4143699003|18002099003|22082099003|261028144727099003|261026140227099003|261022105027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: d1+CkUcRDsmTNSjwmUK2bTD3kmjK2zIyhmkJ/KEQOzNev6Nwisyli8nBWc6L2kxetGM71+NnRJo2mEKgbjacMDoFZtfZ4E0Ps6tBe4ktgWc18/axVK4/KBmt1xa+EX3b1lsNyn6xZhuBa4KXq+SlyK6kJAnzLqZjoT0z9ZHJ8z2SN4A/BIkW6Mh7Q3paUvmzP81poLA1vTrmftltBDOV0+W6UbjaClYHsEjqHGjMuFdxUMlobcRn4eIcC6hSJb8OEH+o8zW1hxJk1YnEFkRtVxCKsQMXbKptwgPhqfeLIoPLZQOaQPmosDMk8Kh9hsyRp/2XDvDB+4mhP2mFRwAUXQclGgNKz9Z7iDlZUhUskMs/5RQX1oTrSOXyP0pXFFVw7U5ISxVXzACEVamNERROBWotTrKLLPWQSgwIxYZGobVNa1Cn0DZuLI03UZNgnjmbbU7Ucs6Kv99p0i5ngMO4ly0i6ZSI29ihU/76JH+/5BcFCyWafsLFgliodqO8FlWF1ZOFt7uQFLsMCF7M3f9MyEK44howP53OjBFHFYMsUUnPpP4T3QT2DsRxsDGwmsskoKhKiNwd0iQ5ul1/WZ6CD9LRrcjaaVekLxzABVtRihg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261022105027099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cmFOZmNrMXMvQVBMWlAyQWJpQzI4OGNLanIyK1V5b0dwUXE0V01lTHFraE92?=
 =?utf-8?B?cjV0MFNmdE5IQjduRzN0MWI4WnFCdmJyelpabERlcWdqL2V3VTRNOWEvUXlV?=
 =?utf-8?B?amh4dlZwa3NZOUZxclI3ejJWUktTbktGMEJrTkpJY3F4ekVHdytETnVNeTVx?=
 =?utf-8?B?OEZjUXUvVnc3Y081OGFyYVQrK1pBazhtV0pramF5VFVTN3JBeWU4ZnZsNVJP?=
 =?utf-8?B?Ync0RVVHdGtMaWM0OXd3cVA3aitHZmkxYWNLM21iaUtadzVab0RMN0xzTjZT?=
 =?utf-8?B?VDNBWTlnTWJoYlZWL3RsSWVJcVhxSGVlVW1PZm9IczcySkRCWDRmSjVSTG9K?=
 =?utf-8?B?ck5JNWdDWUlTcW5qcWRicXExL3VEeE1ZTzl4RHk2VjJvQ3J5MHNwT3hKTGtV?=
 =?utf-8?B?VWtGUE56TUdaU3ZVb3pEeXNaOEJQNjB2UE42M3FaaE1EblQyWFN3aUgzVmFi?=
 =?utf-8?B?U1Z1bUFlZU1BZlkzUGVIbzkyVXhDQ3dkUmdLVTJFckcxVTBoSTUxSGZIMVNC?=
 =?utf-8?B?S096QWNqVXZDUGE0RUY5VC8yeUl1S2duT1c2dWtJc3VFK1lZZlQvQ2ZLOEYr?=
 =?utf-8?B?V2ZNL1o2NnJyL09PaUw4bjl1RU5LWCtHQUxGOWVMSGY4cmRpanBvVGhhN3U0?=
 =?utf-8?B?ZXdHZ0ZETlhKVGRQOXpubEtXMGJzMTlXL3VhdFUrWGRPYkh4b2grTVFsR01n?=
 =?utf-8?B?eVgwRFdIaGovSlB4ZmczYmU4QmkwQVJETkdBU0ZWTDdnT0QzQllzTDR1SGlC?=
 =?utf-8?B?SGVyVC8vL3hXR3pjTWdGSkI3R0loc3luc2pDYmhuMGRSM1dqVjdiZS9lY1JU?=
 =?utf-8?B?d2NwUkk3M3F4VytTaFFBVUZIUU9vb1RqV09VTGFMdktBWmJvK2R4NjFVUHEy?=
 =?utf-8?B?WFJHKzRWL3VLT3IrbWtDU2tqczFNMG1qK29lenFNd1pITGd4bjR3RWlBWmdP?=
 =?utf-8?B?QS8yY1NyaGRSaGhvVTZkYnRkUGt1ZFNPdUVTT1hoV1pVYmx2OTBKVjZEeDc3?=
 =?utf-8?B?RC83VkZrSEdzNUtVd2Vpd29mTytvdE9sMW8wTnpjOEVvTWR3cWZXWXk1TVFP?=
 =?utf-8?B?SS9kT2xVWDcyYUdaRkpBMU1oZkNpZUtwb28vYjdoY09ISVA5UDVHK1J6S2Fp?=
 =?utf-8?B?V2J3MjhZNVRqaU5WaGpTUk9qMVU2L2ZPS0dtT09BU1JRMzhscXZJSmg3Mjdk?=
 =?utf-8?B?NlJiTVZVYi9YRHJzY1YwV3hsanhURWpqTlZ6UXlwWXRFaUZNNmhEWm50eGJj?=
 =?utf-8?B?TitiT01DMDIvaG00VmJqMEwxWGIzTHVYVHlNcDRnNmNqbHhHNDRDMDV5WFhz?=
 =?utf-8?B?dDZYdit3QnNDWWpYRFhhVGVzcHJFdjh0SFVPaFRFMGdpZGoxOURUdC9JZTE0?=
 =?utf-8?B?aVBtV2RHSnBZc3Y3V2VydGpENEZyeWFoeWtFLzMyMjJEUU1SNDVPS0ZaTXVk?=
 =?utf-8?B?OURBa0hYVnJROCsvdUl0K0tDcHFHWG9mYjljU242U0YwK3MwUFRmWmlCQWtP?=
 =?utf-8?B?WldJWkR2ZEpNVTNEazdxOTNWclhWYkNOWkNTbXVKWCszUnpvZ2VaRXZCSFpO?=
 =?utf-8?B?NFRucGQ5aDBKU0V2MFpicHBLbHBmWXFqYmZrTGdIdGdiaUthL0xHQ2E4REV3?=
 =?utf-8?B?d00vVVMvcmNweWc3MjBtNEd6RVN0eEp1S1RlanQydjI1STE5WVNqTUVRL25y?=
 =?utf-8?B?elY2OFhCTG5PUUh1YkNiME9nYk83Z09OVlFrTnlxSm1aK1VDOVpxVC8vYWlN?=
 =?utf-8?B?SVltK3V3T2xJMlczZ21CNEl4M2lTTnlvTmRUYUsvRGQrS0hEc2VjOEZsMVRp?=
 =?utf-8?B?Wk5ybmJJVE5XeW1GZVRvT09ndmN5dUR3QUtzNW1iVG96U01JTmJxZUl3NnhK?=
 =?utf-8?B?VElqL211L3dZNlJnWkpBcEdLRWNtcFJWZklTZG9MNTkzb3REcTVGRXpyOW0w?=
 =?utf-8?B?UUthTTRtRmNOR21KRDNLR1dJa0JwS2k3aUFXV2pqUjk0OXFBb09OWG1sV2Jr?=
 =?utf-8?B?T1c0Y2VqNStKUm9yZnMrblhXcVcxZjhuUU51WmVOamV2UjFEMm1yZTRvS0hx?=
 =?utf-8?B?ZWZTSWZ4SjJrN2tTcUhmWWJ5UGhvMzB2RExML1FkWCtLb0pVKzY1aXlwSVNp?=
 =?utf-8?B?d0lmR1NDRVUrZnlzMHZaVUZjTG05bmdmUjNQbStUekRabkxHYXIwRlpjZVlt?=
 =?utf-8?B?cnJmeWdheFh2d1JhMERNV09lR3d5UGUzYktNZ3BSc29rSU9vWTlNVXJrMmk5?=
 =?utf-8?B?dWhIekY5ajEybDc3VmExOFFJZzRjeDN1Z2NGSmRjNm9NbUwwbFN6V29WYTgw?=
 =?utf-8?B?UzE1bjdtVGtrYm9waEFib2wxbjJuK0NFNHIrNGdsK2NFOHpPVXlydz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a491b613-b9ec-4c56-35f3-08df5a88b298
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:52:06.9775
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 79AGCnItY31icV8clR2T4LBVpSlcRHRkkpR8ka6Ch6fajc2iXCRPrjlYzSqaJylZ1Ix93WdN6lE3vaEYhGWQLg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SG2PR03MB6586
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_005213_883285_0BDFC2E1 
X-CRM114-Status: GOOD (  12.19  )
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ck9uIDEyLzEwLzIwMjYgNzo0NyBQTSwgc2FzaGlrby1ib3RAa2VybmVsLm9yZyB3cm90ZToKPiBU
aGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAy
IHBvdGVudGlhbAo+IGlzc3VlcyB0byBjb25zaWRlcjoKPiAtIFtNZWRpdW1dIGNsazogbWVzb246
IGcxMmE6IHJlbW92aW5nIFBMTCBuIGJyZWFrcyBjbGtfc2V0X3JhdGUoKSB1bnRpbAo+ICAgIGxh
dGVyIHBhdGNoCj4gLSBbTWVkaXVtXSBjbGs6IG1lc29uOiBnMTJhOiB3cm9uZyB6ZXJvLWRpdmlz
b3IgZmxhZyBvbiBnMTJhX2hkbWlfcHJlZGl2Cj4gLS0KPgoKWyAuLi4gXQoKPiArc3RhdGljIHN0
cnVjdCBjbGtfcmVnbWFwIGcxMmFfaGRtaV9wcmVkaXYgPSB7Cj4gKyAgICAgLmRhdGEgPSAmKHN0
cnVjdCBjbGtfcmVnbWFwX2Rpdl9kYXRhKXsKPiArICAgICAgICAgICAgIC5vZmZzZXQgPSBISElf
SERNSV9QTExfQ05UTDAsCj4gKyAgICAgICAgICAgICAuc2hpZnQgID0gMTAsCj4gKyAgICAgICAg
ICAgICAud2lkdGggID0gNSwKPiArICAgICAgICAgICAgIC5mbGFncyAgPSBDTEtfRElWSURFUl9P
TkVfQkFTRUQgfCBDTEtfRElWSURFUl9BTExPV19aRVJPLAo+ICsgICAgIH0sCj4gKyAgICAgLmh3
LmluaXQgPSAmKHN0cnVjdCBjbGtfaW5pdF9kYXRhKXsKPiArICAgICAgICAgICAgIC5uYW1lID0g
ImhkbWlfcHJlZGl2IiwKPiArICAgICAgICAgICAgIC5vcHMgPSAmY2xrX3JlZ21hcF9kaXZpZGVy
X3JvX29wcywKPiArICAgICAgICAgICAgIC5wYXJlbnRfZGF0YSA9ICYoY29uc3Qgc3RydWN0IGNs
a19wYXJlbnRfZGF0YSkgewo+ICsgICAgICAgICAgICAgICAgICAgICAuZndfbmFtZSA9ICJ4dGFs
IiwKPiArICAgICAgICAgICAgIH0sCj4gKyAgICAgICAgICAgICAubnVtX3BhcmVudHMgPSAxLAo+
ICsgICAgICAgICAgICAgLyoKPiArICAgICAgICAgICAgICAqIERpc3BsYXkgZGlyZWN0bHkgaGFu
ZGxlIGhkbWkgcGxsIHJlZ2lzdGVycyBBVE0sIHdlIG5lZWQKPiArICAgICAgICAgICAgICAqIE5P
Q0FDSEUgdG8ga2VlcCBvdXIgdmlldyBvZiB0aGUgY2xvY2sgYXMgYWNjdXJhdGUgYXMgcG9zc2li
bGUKPiArICAgICAgICAgICAgICAqLwo+ICsgICAgICAgICAgICAgLmZsYWdzID0gQ0xLX0dFVF9S
QVRFX05PQ0FDSEUsCj4gKyAgICAgfSwKPiArfTsKPiBbU2V2ZXJpdHk6IE1lZGl1bV0KPiBTaG91
bGQgZzEyYV9oZG1pX3ByZWRpdiB1c2UgQ0xLX0RJVklERVJfSU5WQUxJRF9aRVJPIGluc3RlYWQg
b2YKPiBDTEtfRElWSURFUl9BTExPV19aRVJPPwo+Cj4gV2l0aCBDTEtfRElWSURFUl9BTExPV19a
RVJPLCBfZ2V0X2RpdigpIG1hcHMgYW4gdW5pbml0aWFsaXplZCB6ZXJvCj4gcHJlLWRpdmlkZXIg
KGZvciBleGFtcGxlIG9uIGhlYWRsZXNzIGJvb3QgYmVmb3JlIERSTSBjb25maWd1cmVzIEhETUkp
IHRvCj4gYSBkaXZpc29yIG9mIDEuICBUaGF0IGNhdXNlcyBnMTJhX2hkbWlfcHJlZGl2IHRvIHJl
cG9ydCAyNCBNSHogaW5zdGVhZCBvZgo+IDAgSHogKGFuZCBkaXZpZGVyX3JvX2RldGVybWluZV9y
YXRlKCkgdG8gc3VjY2VlZCBpbnN0ZWFkIG9mIHJldHVybmluZwo+IC1FSU5WQUwpLCBzbyBnMTJh
X2hkbWlfcGxsX2RjbyBhbmQgaXRzIGNoaWxkcmVuIHJlcG9ydCBhIGJvZ3VzIG5vbi16ZXJvCj4g
cmF0ZSB3aGVuZXZlciBtIG9yIGZyYWMgaXMgbm9uLXplcm8uCj4KPiBQcmV2aW91c2x5LCBtZXNv
bl9jbGtfcGxsX3JlY2FsY19yYXRlKCkgcmV0dXJuZWQgMCBIeiB3aGVuIG4gPT0gMCwKPiBtYXRj
aGluZyB0aGUgaGFyZHdhcmUgZW5jb2Rpbmcgd2hlcmUgTiA9IDEgaXMgZGl2aWRlLWJ5LTEgYW5k
IE4gPSAwIGlzCj4gaW52YWxpZC4KCgpZZXMsIEl0IHNob3VsZCBiZSBDTEtfRElWSURFUl9BTExP
V19aRVJPLgoKPgo+IC0tCj4gU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRl
di8jL3BhdGNoc2V0LzIwMjYxMjEwLW1lc29uX3JlZmFjdG9yX24tdjQtMC1jOWM4MDhiNGE3YWRA
YW1sb2dpYy5jb20/cGFydD05CgotLQoKSmlhbgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFt
bG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
