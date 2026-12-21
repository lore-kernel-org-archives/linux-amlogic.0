Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571F0606A332
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 10:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QOf3EYDY;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=KFhRuGpR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WbB7Ll8XadFqS/IQ62/nbHbQ/TPcgB3m5qamUErrYjY=; b=QOf3EYDYHzroju0GABT7JM+rZ9
	KdM9cspZQm/kEoJpzPCsOiJ//oLBsHdt7M/TRT5y2nzQhmCK2sr/FDX4TZwPSybghyoLfTymzVkkd
	81L0Ooht5BZysGlGYgKC4a64qc+Y/5ugZoUjbgPC3NgrdeTbqOjRkgcTs5k6p3DiKTYtfjMoBnak7
	mHed1zOmq78fZl6tQjy1TkarPc3jBM2c8DvPOIcDO1KYy5oX3NHNQfDJ3/+tUngLFZn9/lZgB/fsz
	vgUslYQOsHR6RU9q1eFWRNEx23Et99QtzmhPpqPmOWsOMJLsAmWsUGo03gMKsyxtvZYMrWZ9b0bmX
	fk5wCFKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfb0R-00000007mKm-3qUd;
	Mon, 21 Dec 2026 10:52:39 +0000
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfb0P-00000007mJe-1EN2;
	Mon, 21 Dec 2026 10:52:38 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s7tdnFSdtIx8qf65JUUba2w5SI6s90wAxBRuZ4ORJU88EXIQxkiUEciPSUJwFrpzv5nX/79Xp3mBqP2WYcPF+y79gj4bBesbrpfR5rKAflFx0eNgLpRRUlhagMXtfyc2ymdMkt6J4cCGHkMi/E+oLQiRUBbvLg3D01OS4EPKu9OmKbWGM3Y6uZX9VpoUMOaPoBV3Fxt/vOYJUwvhxhXzD4l7ID4m2oURA8oxhZTqtiX7zybW5ylhtJg395LR/6JA0LieHFuLX4q8hXK0T2JHTuLC9hGnoPeLsWfHrZ1VdNKl0VwePVQ3GABgwo6INUbjfTV5gYBJ0FuAMFO4y2IZ8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cNF/hXMcubovcv17qGiWoWXnk1OTniH13MmqqTd+Y9o=;
 b=mQ0YxI+NS+hUuE1EVhGW9/LOlTNDyyHovt8qLFz7fVixHE5E08la3Rk85NCwzJBhmcR1tQYuWS+Dm+BuhnJTMUGKWgsqse0OgqxE13ZGImmyy2lYYkBlXf296OP2ewHXBSi0rk/Mw2DNybL0mbnLIoZqrPig9QDN/n7KUGFGvy36iBa+9EYOymQqyIbkUasVxEPiVKmH2PBWQGy/t4QlK8XrBblsqq2MVo5d1XsZOWlkRK3mq+F3qfMYafvLOZWjDTxXqwppUH0n940fvLpvyYtzvsl8lKKO0b2nIrVjnUJdtXTsu5/LGuNFKB580TztSBs4qIbjoZytyvaS7plsaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cNF/hXMcubovcv17qGiWoWXnk1OTniH13MmqqTd+Y9o=;
 b=KFhRuGpRvq0N0HUDRY98KirCCyokzo+mAzcIlSKE50t/yFVEyjfvhMXgO7vDrwIt4WtEbU5736+ge/J2omP0ijiLR/uRQtYGqkEjlo4zw1dDEiE+vWowyqG/+pSvXN1akGvSUT75xa22vbDzUm51wuDLf9rhx8/Y2mvm4jGsbzjmo3R4ZOBH3PGyG+tbcZbcN2HnycCxfp9iW7pbgOWjon53ghhFpCQ3otm2y5VK45EYGHks30wk403R9xWqkkBPOdpyHhIJ/URFiy5mpaMCYkZU6oNNjEviwqd7z+jGJGt6dWHC9IfM2hqNaDufVJg1sr7wzYXKE+f44clz2l06DA==
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com (2603:1096:400:289::14)
 by SEYPR03MB7965.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 10:52:26 +0000
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4]) by TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 10:52:26 +0000
Message-ID: <dd9e9e7b-d35c-49b2-baac-ad01b1b4402a@amlogic.com>
Date: Mon, 21 Dec 2026 18:52:22 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 2/3] pwm: meson: add the PWM count driver data
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 linux-pwm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, Alexandre Mergnat <amergnat@baylibre.com>
References: <20261201-s6-s7-pwm-v6-0-703cc13d4da5@amlogic.com>
 <20261201-s6-s7-pwm-v6-2-703cc13d4da5@amlogic.com>
 <ayj2TFHDlpApnY5N@monoceros>
Content-Language: en-US
From: Xianwei Zhao <xianwei.zhao@amlogic.com>
In-Reply-To: <ayj2TFHDlpApnY5N@monoceros>
X-ClientProxiedBy: SEWP216CA0012.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2b4::18) To TYZPR03MB6896.apcprd03.prod.outlook.com
 (2603:1096:400:289::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR03MB6896:EE_|SEYPR03MB7965:EE_
X-MS-PublicTrafficType: Email
client-request-id: 676d29ac-ae42-446d-992e-c246a5e11398
request-id: b8ad40cf-8c96-48c2-939b-08df5f508018
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|376014|56012099006|4143699003|11063799006|5023799004|6133799003|3023799007|22082099003|18002099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: T0I/0cXv6L8X91Vf847Ds3qeI/eFGclit2GBuOle8WUAsL4mu6uH7CZFr+IIRTIN0GHWEStll3K/X/tHia5JZeOsb97v9VwzzcvDylA5d7YiKn5uWFxi5SY0i9b666aOwuqI4t2V8RzStzHBJQbvnd6Z0W8kMDJaCRXwOTN55OxwPD6C7nyInbEgrOXYZSOGiEtWIVuDjQBdpeBkvtLd8AIydGblr7TTriFvDe1EIQfwOxoATLTzXiUpVAWwq1XtOhWDkq6n9cBWXqAEmCs6v3sR9vWV9Km6OQv31jtnQpIk+l/e9lQXYAAV5QRkAwCuIGZAsah7ezrINtI349cFb7BrJA23Sfiz4+sFcqo0MZisLJls/uTLGrxmjLBKvvNjEps/S4r/tB+UcRou05j6e41SUcrQDhvvQLxNGKBKIoBJ0lFEuuRn9dLn/ta3uaA7oxRMzDjzlt3dF0MS2n0Ax8p+Dr8haub5eMlpu0KqK9YwHHWgla7TdPdHNWIA++EN7eDCmmnM8A1ms/3pmQwB7HWb+CXmXdvudmMD+s88LODyZvzXQ+6kQ0Pwac+OqO7+K0oeYGgfwJE4GNJTIerCzSkGJ4Rtj37zmZrCKqIU7lGLJC/4kYXtI7GDcWJjsVXS8qjCOIbZinxPR3AcTP3EwyjDG3pC0MN6dWIxTQjlGx8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(56012099006)(4143699003)(11063799006)(5023799004)(6133799003)(3023799007)(22082099003)(18002099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VEhCOVF0ZUxJdUVHMHZpWnJua1JKbnFuNVBKeWZIT3NzaE4xNHJJejhlT0F3?=
 =?utf-8?B?bFM2OG50WlRyczl5Vm53MGlPbVZSK1RsTjhVcEtZU2dBRk5nS0ZmNDM3QVVX?=
 =?utf-8?B?WUdhcmhzbzVIUjJqTnEwK0xnRjgwNm9hQm1VUDg3L3NBMkVLWVczaWlRRmVj?=
 =?utf-8?B?aU8valgrVXhpN1UvOFB5NmpsaHcxNGEwbS9GeXlzYWhlWVdrTElnUjhZdFYw?=
 =?utf-8?B?eW9kVWJHS1ZEZmMyWUFqc09YNS9BYnZSaW1CWEkxUkJpZkF3SkJJSW9HbkJw?=
 =?utf-8?B?UEk1cHRQUDR4QW9mS29NcG43RE5rWkt6SzMrazJpY0pTT25sVkxvMldpdW80?=
 =?utf-8?B?VDBwMG5PbzZuWVVkWkJHTGczSmFEeTZkV3RIRXdnRjhhVU1SUDZqSGZMaVFQ?=
 =?utf-8?B?c3pjSy94NmljMDVaR0NOYXRjUTY4T1pDUUN5Nm5oT2FYUkJzV2pxTXc1MVkr?=
 =?utf-8?B?aUF5MEtRTzhob0xmMHlybCt0azgrRnRzUEdoQVNKcDV6VExEeUtxemxGSVRO?=
 =?utf-8?B?cjhWUGRQcm9td1l2Z05qdzRPV3NwZ3dTY1NaNlFKRHhUVkVRM1d3bVFHVmVZ?=
 =?utf-8?B?R1QzQkJUcUlQcnRadGJ2V2Q0TVlmeU95K2xBa1JJL2RoYUVDK2xYZ2p4dkZX?=
 =?utf-8?B?V0tCSSt1MGMvOUZuVks0WEg1REQxSnFGU0l5NXR1TG5oRTFoZncwWldTQWx4?=
 =?utf-8?B?UWNSY1BUdGFCaWRsaXU0YmlZNS80T2dCQ2tHUEoxMUtwMU9rVlhHWDhHcExR?=
 =?utf-8?B?enFxR25tOVhreUp4MHVzSzNvUUljL0xJMFQ0dlh6amFTR1FvZEdlMWpNQk9D?=
 =?utf-8?B?bjY2Y3M4a3VCbGE4OFNUVnNJNWp4WG1JQnd3ZDFwVmJwOXByMzQ3dUd0RUMz?=
 =?utf-8?B?cmtPSmFsRE1mcis2TUpKM3BLMXBFT3NselhZejMwR0VrbXR2SkFwRkdBRmc3?=
 =?utf-8?B?THU5QUpkUzkxaklFRWJCamZja3Rjd25zY1VRSUx5TDdQNG12c0VEMDNnbloz?=
 =?utf-8?B?NzZhM2lNcGRpamZsRjdJTkF5U1E0bHVKRUJBbEVwSmUzd2tnUDFYbGFSY2Jl?=
 =?utf-8?B?WmtzenhzeExPeVJQdWorcFhpR3NtQWJDVXd6ai93bEoxQnQvUTBvVDdWK3dm?=
 =?utf-8?B?QTdieGdsVnlkbVNxRUtlTnhvNGk1alZJdFRIcVhHVENuZTBNM2hOT2ZoUUxX?=
 =?utf-8?B?MGxMOG5TL08rZzhqOFR1d0lvd0hDa2R4NGJ3RElXdHhuZ2NEWVRNM3QvVG1R?=
 =?utf-8?B?YmRIZFl1Y1NpN3FZUGhESlpKU3lXQm5obkY0UXo5dWhBN3hwcGR2TFhmbnYy?=
 =?utf-8?B?allmM20zVzVtKzU1TExKRUg3MGZzRjRRUVNkc2g0NlhNcnBSUVVJUlp6aStR?=
 =?utf-8?B?MjRTMHJEWWV4Y0Z4SE1yVUsxdVczd29xbGNYOVNMWUlmTmxmNGZ5TFZSYTQ0?=
 =?utf-8?B?ZU1TbXczRlNVbmgzSkZWRUppWGRqM04vOTJpRXdHUlFoVG9TOVVOTjQvcHRp?=
 =?utf-8?B?Qm1FcmRKQUVITkx1OWFLdm41RmR3bjlCVTAvdXhKL3Zwa2lnS2dEdnM3cDlM?=
 =?utf-8?B?dHRjcG1kb1FzeWt3Nkx5SmZ1WDJXSWpXOTRtNUUzajhCZmtXbmZQdUZZTDFM?=
 =?utf-8?B?aWVRSUo4WVA5aEZIakw0ZDBUbmZ0UjAvUHNxUUcvUVdpNzhvVUowVDRDLytL?=
 =?utf-8?B?bytXSFUzZmRIS2MvOGFBc2gzbmlGc0VQZDZBWW44emJwSDBYM3paZ1NpY3Qr?=
 =?utf-8?B?b2dORk1jeFlyNzlJaTA0RXplemdSdWpaZWdmS25ySWlhaWRzUlRPTUJ2SHBF?=
 =?utf-8?B?ckhFK3Z3Mys3eFhZQ3VMYjA2ZWJlUWQvNVh3UFpRQlQvMFNsVTRSclZieDlz?=
 =?utf-8?B?QUN0U004d0JkOTRLSEZ0L3ZJQ0ZpMzVmMkFWVlVySVJZRnVVSlNoc2RUbjBl?=
 =?utf-8?B?bGFKOEZzOGpvM084d1haUjd3eWdOQS9Zem5nNWpwczdXWGhDY29Ja3pONHFU?=
 =?utf-8?B?VTNCVXAzZ1NZMWFVbkY2SldiR2trS3BlQlJ4L1FwU01IUFIzT3o5SFhhc0dT?=
 =?utf-8?B?a3U3RDdZdzN0eWxhaHplK1l2bzJ0L3JaeUpNZDhBK25FeDVqRll3eEFYcE1t?=
 =?utf-8?B?TEpEOVV5WGJmUnhmeXlSN25ZckVReEptS3BFTGtiMDVqbzZSb0pJT1NQaUVy?=
 =?utf-8?B?UWpmMDAzQm8zTmd1YXpBcGc0ZVYreUlTWjFwdnd4L0RYS1daVnZ2aFc4d3po?=
 =?utf-8?B?S0t4U3ZxcjBybGRJWUh4Wmprc1NuMTJvdDNvNFdCalV1NmZRRUE1NnhCamZM?=
 =?utf-8?B?c3hQUFQ5M1I4MFY4b1F0ZlpBREgyRGZ6djRNSVcxbVMveERhc2wxUT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b8ad40cf-8c96-48c2-939b-08df5f508018
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB6896.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 10:52:26.3530
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OhjeO+Wkv6tfpVykOsTJfphZxvrkyH+7tt9dtsfvCjlYDIXod/JhgxDK84PXv+rTg62nMGlVnqC2aXWVOGH+ZYPKTdi7Trmo/NMRWKWayqg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR03MB7965
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_025237_460857_80A4C6D3 
X-CRM114-Status: GOOD (  21.21  )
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVXdlLAogICBUaGFua3MgZm9yIHlvdXIgcmV2aWV3LgoKT24gMjAyNi8xMi8yMSAxNzo1Mywg
VXdlIEtsZWluZS1Lw7ZuaWcgd3JvdGU6Cj4gU3ViamVjdDoKPiBSZTogW1BBVENIIHY2IDIvM10g
cHdtOiBtZXNvbjogYWRkIHRoZSBQV00gY291bnQgZHJpdmVyIGRhdGEKPiBGcm9tOgo+IFV3ZSBL
bGVpbmUtS8O2bmlnIDx1a2xlaW5la0BrZXJuZWwub3JnPgo+IERhdGU6Cj4gMjAyNi8xMi8yMSAx
Nzo1Mwo+IAo+IFRvOgo+IHhpYW53ZWkuemhhb0BhbWxvZ2ljLmNvbQo+IENDOgo+IFJvYiBIZXJy
aW5nIDxyb2JoQGtlcm5lbC5vcmc+LCBLcnp5c3p0b2YgS296bG93c2tpIDxrcnprK2R0QGtlcm5l
bC5vcmc+LCAKPiBDb25vciBEb29sZXkgPGNvbm9yK2R0QGtlcm5lbC5vcmc+LCBIZWluZXIgS2Fs
bHdlaXQgCj4gPGhrYWxsd2VpdDFAZ21haWwuY29tPiwgTmVpbCBBcm1zdHJvbmcgPG5laWwuYXJt
c3Ryb25nQGxpbmFyby5vcmc+LCAKPiBLZXZpbiBIaWxtYW4gPGtoaWxtYW5AYmF5bGlicmUuY29t
PiwgSmVyb21lIEJydW5ldCAKPiA8amJydW5ldEBiYXlsaWJyZS5jb20+LCBNYXJ0aW4gQmx1bWVu
c3RpbmdsIAo+IDxtYXJ0aW4uYmx1bWVuc3RpbmdsQGdvb2dsZW1haWwuY29tPiwgbGludXgtcHdt
QHZnZXIua2VybmVsLm9yZywgCj4gZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmcsIGxpbnV4LWtl
cm5lbEB2Z2VyLmtlcm5lbC5vcmcsIAo+IGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFk
Lm9yZywgbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnLCAKPiBBbGV4YW5kcmUgTWVy
Z25hdCA8YW1lcmduYXRAYmF5bGlicmUuY29tPgo+IAo+IAo+IAo+IE9uIFR1ZSwgRGVjIDAxLCAy
MDI2IGF0IDAzOjM0OjEzQU0gKzAwMDAsIFhpYW53ZWkgWmhhbyB2aWEgQjQgUmVsYXkgd3JvdGU6
Cj4+IEZyb206IFhpYW53ZWkgWmhhbzx4aWFud2VpLnpoYW9AYW1sb2dpYy5jb20+Cj4+Cj4+IFRv
IHByZXBhcmUgYWRkaW5nIHN1cHBvcnQgZm9yIFM2LCBTNyBhbmQgUzdEIFNvQ3Mgd2hpY2ggZG9u
J3QgaGF2ZSAyCj4+IGJ1dCAxIFBXTSBvdXRwdXRzLCBtYWtlIHRoZSB2YXJpb3VzIGxvb3BzIGl0
ZXJhdGUgdXNpbmcgY2hpcC0+bnB3bQo+PiBpbnN0ZWFkIG9mIHRoZSBjb25zdGFudCBNRVNPTl9O
VU1fUFdNUy4gQWRkIG5wd20gdG8gc3RydWN0Cj4+IG1lc29uX3B3bV9kYXRhLCBhbmQgc2V0IC5u
cHdtID0gMiBmb3IgZXhpc3RpbmcgdmFyaWFudHMuCj4+Cj4+IFJldmlld2VkLWJ5OiBBbGV4YW5k
cmUgTWVyZ25hdDxhbWVyZ25hdEBiYXlsaWJyZS5jb20+Cj4+IFNpZ25lZC1vZmYtYnk6IFhpYW53
ZWkgWmhhbzx4aWFud2VpLnpoYW9AYW1sb2dpYy5jb20+Cj4+IC0tLQo+PiAgIGRyaXZlcnMvcHdt
L3B3bS1tZXNvbi5jIHwgMjAgKysrKysrKysrKysrKysrKystLS0KPj4gICAxIGZpbGUgY2hhbmdl
ZCwgMTcgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKPj4KPj4gZGlmZiAtLWdpdCBhL2Ry
aXZlcnMvcHdtL3B3bS1tZXNvbi5jIGIvZHJpdmVycy9wd20vcHdtLW1lc29uLmMKPj4gaW5kZXgg
M2EyOGM4NTMwODlmLi5hNGI1ZjM4Nzc2MDcgMTAwNjQ0Cj4+IC0tLSBhL2RyaXZlcnMvcHdtL3B3
bS1tZXNvbi5jCj4+ICsrKyBiL2RyaXZlcnMvcHdtL3B3bS1tZXNvbi5jCj4+IEBAIC0xMDgsNiAr
MTA4LDcgQEAgc3RydWN0IG1lc29uX3B3bV9kYXRhIHsKPj4gICAJaW50ICgqY2hhbm5lbHNfaW5p
dCkoc3RydWN0IHB3bV9jaGlwICpjaGlwKTsKPj4gICAJYm9vbCBoYXNfY29uc3RhbnQ7Cj4+ICAg
CWJvb2wgaGFzX3BvbGFyaXR5Owo+PiArCXU4IG5wd207Cj4+ICAgfTsKPj4gICAKPj4gICBzdHJ1
Y3QgbWVzb25fcHdtIHsKPj4gQEAgLTQ0MCw3ICs0NDEsNyBAQCBzdGF0aWMgaW50IG1lc29uX3B3
bV9pbml0X2Nsb2Nrc19tZXNvbjhiKHN0cnVjdCBwd21fY2hpcCAqY2hpcCwKPj4gICAJY2hhciBu
YW1lWzI1NV07Cj4+ICAgCWludCBlcnI7Cj4+ICAgCj4+IC0JZm9yIChpID0gMDsgaSA8IE1FU09O
X05VTV9QV01TOyBpKyspIHsKPj4gKwlmb3IgKGkgPSAwOyBpIDwgY2hpcC0+bnB3bTsgaSsrKSB7
Cj4+ICAgCQlzdHJ1Y3QgbWVzb25fcHdtX2NoYW5uZWwgKmNoYW5uZWwgPSAmbWVzb24tPmNoYW5u
ZWxzW2ldOwo+PiAgIAkJc3RydWN0IGNsa19wYXJlbnRfZGF0YSBkaXZfcGFyZW50ID0ge30sIGdh
dGVfcGFyZW50ID0ge307Cj4+ICAgCQlzdHJ1Y3QgY2xrX2luaXRfZGF0YSBpbml0ID0ge307Cj4+
IEBAIC01ODAsNiArNTgxLDcgQEAgc3RhdGljIGludCBtZXNvbl9wd21faW5pdF9jaGFubmVsc19w
ZXJfY2hhbm5lbF9jbGsoc3RydWN0IHB3bV9jaGlwICpjaGlwKQo+PiAgIHN0YXRpYyBjb25zdCBz
dHJ1Y3QgbWVzb25fcHdtX2RhdGEgcHdtX21lc29uOGJfZGF0YSA9IHsKPj4gICAJLnBhcmVudF9u
YW1lcyA9IHsgInh0YWwiLCBOVUxMLCAiZmNsa19kaXY0IiwgImZjbGtfZGl2MyIgfSwKPj4gICAJ
LmNoYW5uZWxzX2luaXQgPSBtZXNvbl9wd21faW5pdF9jaGFubmVsc19tZXNvbjhiX2xlZ2FjeSwK
Pj4gKwkubnB3bSA9IDIsCj4+ICAgfTsKPj4gICAKPj4gICAvKgo+PiBAQCAtNTg5LDYgKzU5MSw3
IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgbWVzb25fcHdtX2RhdGEgcHdtX21lc29uOGJfZGF0YSA9
IHsKPj4gICBzdGF0aWMgY29uc3Qgc3RydWN0IG1lc29uX3B3bV9kYXRhIHB3bV9neGJiX2FvX2Rh
dGEgPSB7Cj4+ICAgCS5wYXJlbnRfbmFtZXMgPSB7ICJ4dGFsIiwgImNsazgxIiwgTlVMTCwgTlVM
TCB9LAo+PiAgIAkuY2hhbm5lbHNfaW5pdCA9IG1lc29uX3B3bV9pbml0X2NoYW5uZWxzX21lc29u
OGJfbGVnYWN5LAo+PiArCS5ucHdtID0gMiwKPj4gICB9Owo+PiAgIAo+PiAgIHN0YXRpYyBjb25z
dCBzdHJ1Y3QgbWVzb25fcHdtX2RhdGEgcHdtX2F4Z19lZV9kYXRhID0gewo+PiBAQCAtNTk2LDYg
KzU5OSw3IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgbWVzb25fcHdtX2RhdGEgcHdtX2F4Z19lZV9k
YXRhID0gewo+PiAgIAkuY2hhbm5lbHNfaW5pdCA9IG1lc29uX3B3bV9pbml0X2NoYW5uZWxzX21l
c29uOGJfbGVnYWN5LAo+PiAgIAkuaGFzX2NvbnN0YW50ID0gdHJ1ZSwKPj4gICAJLmhhc19wb2xh
cml0eSA9IHRydWUsCj4+ICsJLm5wd20gPSAyLAo+PiAgIH07Cj4+ICAgCj4+ICAgc3RhdGljIGNv
bnN0IHN0cnVjdCBtZXNvbl9wd21fZGF0YSBwd21fYXhnX2FvX2RhdGEgPSB7Cj4+IEBAIC02MDMs
NiArNjA3LDcgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBtZXNvbl9wd21fZGF0YSBwd21fYXhnX2Fv
X2RhdGEgPSB7Cj4+ICAgCS5jaGFubmVsc19pbml0ID0gbWVzb25fcHdtX2luaXRfY2hhbm5lbHNf
bWVzb244Yl9sZWdhY3ksCj4+ICAgCS5oYXNfY29uc3RhbnQgPSB0cnVlLAo+PiAgIAkuaGFzX3Bv
bGFyaXR5ID0gdHJ1ZSwKPj4gKwkubnB3bSA9IDIsCj4+ICAgfTsKPj4gICAKPj4gICBzdGF0aWMg
Y29uc3Qgc3RydWN0IG1lc29uX3B3bV9kYXRhIHB3bV9nMTJhX2VlX2RhdGEgPSB7Cj4+IEBAIC02
MTAsNiArNjE1LDcgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBtZXNvbl9wd21fZGF0YSBwd21fZzEy
YV9lZV9kYXRhID0gewo+PiAgIAkuY2hhbm5lbHNfaW5pdCA9IG1lc29uX3B3bV9pbml0X2NoYW5u
ZWxzX21lc29uOGJfbGVnYWN5LAo+PiAgIAkuaGFzX2NvbnN0YW50ID0gdHJ1ZSwKPj4gICAJLmhh
c19wb2xhcml0eSA9IHRydWUsCj4+ICsJLm5wd20gPSAyLAo+PiAgIH07Cj4+ICAgCj4+ICAgc3Rh
dGljIGNvbnN0IHN0cnVjdCBtZXNvbl9wd21fZGF0YSBwd21fZzEyYV9hb19hYl9kYXRhID0gewo+
PiBAQCAtNjE3LDYgKzYyMyw3IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgbWVzb25fcHdtX2RhdGEg
cHdtX2cxMmFfYW9fYWJfZGF0YSA9IHsKPj4gICAJLmNoYW5uZWxzX2luaXQgPSBtZXNvbl9wd21f
aW5pdF9jaGFubmVsc19tZXNvbjhiX2xlZ2FjeSwKPj4gICAJLmhhc19jb25zdGFudCA9IHRydWUs
Cj4+ICAgCS5oYXNfcG9sYXJpdHkgPSB0cnVlLAo+PiArCS5ucHdtID0gMiwKPj4gICB9Owo+PiAg
IAo+PiAgIHN0YXRpYyBjb25zdCBzdHJ1Y3QgbWVzb25fcHdtX2RhdGEgcHdtX2cxMmFfYW9fY2Rf
ZGF0YSA9IHsKPj4gQEAgLTYyNCwyMiArNjMxLDI2IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgbWVz
b25fcHdtX2RhdGEgcHdtX2cxMmFfYW9fY2RfZGF0YSA9IHsKPj4gICAJLmNoYW5uZWxzX2luaXQg
PSBtZXNvbl9wd21faW5pdF9jaGFubmVsc19tZXNvbjhiX2xlZ2FjeSwKPj4gICAJLmhhc19jb25z
dGFudCA9IHRydWUsCj4+ICAgCS5oYXNfcG9sYXJpdHkgPSB0cnVlLAo+PiArCS5ucHdtID0gMiwK
Pj4gICB9Owo+PiAgIAo+PiAgIHN0YXRpYyBjb25zdCBzdHJ1Y3QgbWVzb25fcHdtX2RhdGEgcHdt
X21lc29uOF92Ml9kYXRhID0gewo+PiAgIAkuY2hhbm5lbHNfaW5pdCA9IG1lc29uX3B3bV9pbml0
X2NoYW5uZWxzX21lc29uOGJfdjIsCj4+ICsJLm5wd20gPSAyLAo+PiAgIH07Cj4+ICAgCj4+ICAg
c3RhdGljIGNvbnN0IHN0cnVjdCBtZXNvbl9wd21fZGF0YSBwd21fbWVzb25fYXhnX3YyX2RhdGEg
PSB7Cj4+ICAgCS5jaGFubmVsc19pbml0ID0gbWVzb25fcHdtX2luaXRfY2hhbm5lbHNfbWVzb244
Yl92MiwKPj4gICAJLmhhc19jb25zdGFudCA9IHRydWUsCj4+ICAgCS5oYXNfcG9sYXJpdHkgPSB0
cnVlLAo+PiArCS5ucHdtID0gMiwKPj4gICB9Owo+PiAgIAo+PiAgIHN0YXRpYyBjb25zdCBzdHJ1
Y3QgbWVzb25fcHdtX2RhdGEgcHdtX3M0X2RhdGEgPSB7Cj4+ICAgCS5jaGFubmVsc19pbml0ID0g
bWVzb25fcHdtX2luaXRfY2hhbm5lbHNfcGVyX2NoYW5uZWxfY2xrLAo+PiAgIAkuaGFzX2NvbnN0
YW50ID0gdHJ1ZSwKPj4gICAJLmhhc19wb2xhcml0eSA9IHRydWUsCj4+ICsJLm5wd20gPSAyLAo+
PiAgIH07Cj4+ICAgCj4+ICAgc3RhdGljIGNvbnN0IHN0cnVjdCBvZl9kZXZpY2VfaWQgbWVzb25f
cHdtX21hdGNoZXNbXSA9IHsKPj4gQEAgLTY5OSw5ICs3MTAsMTIgQEAgc3RhdGljIGludCBtZXNv
bl9wd21fcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikKPj4gICB7Cj4+ICAgCXN0
cnVjdCBwd21fY2hpcCAqY2hpcDsKPj4gICAJc3RydWN0IG1lc29uX3B3bSAqbWVzb247Cj4+ICsJ
Y29uc3Qgc3RydWN0IG1lc29uX3B3bV9kYXRhICpwZGF0YSA9IG9mX2RldmljZV9nZXRfbWF0Y2hf
ZGF0YSgmcGRldi0+ZGV2KTsKPiBJJ20gYXdhcmUgdGhpcyBpcyBqdXN0IG1vdmluZyB0aGluZ3Mg
c28gdXNpbmcgb2ZfZGV2aWNlX2dldF9tYXRjaF9kYXRhKCkKPiBpcyBmaW5lLiBJZiB5b3Ugd2Fu
dCBhZGQgY29udmVydGluZyB0byBkZXZpY2VfZ2V0X21hdGNoX2RhdGEoKSBvbiB5b3VyCj4gdG9k
byBsaXN0Lgo+IAoKT0ssIG9uY2UgdGhpcyBwYXRjaCBpcyBtZXJnZWQsIEknbGwgc3VibWl0IGEg
c2VwYXJhdGUgcGF0Y2ggZm9yIHRoZSAKY29ycmVzcG9uZGluZyBjaGFuZ2VzLgoKPj4gICAJaW50
IGVycjsKPj4gICAKPj4gLQljaGlwID0gZGV2bV9wd21jaGlwX2FsbG9jKCZwZGV2LT5kZXYsIE1F
U09OX05VTV9QV01TLCBzaXplb2YoKm1lc29uKSk7Cj4+ICsJaWYgKHBkYXRhLT5ucHdtID4gMikK
PiBzLzIvTUVTT05fTlVNX1BXTVMvID8KPiAKPj4gKwkJcmV0dXJuIC1FSU5WQUw7Cj4+ICsJY2hp
cCA9IGRldm1fcHdtY2hpcF9hbGxvYygmcGRldi0+ZGV2LCBwZGF0YS0+bnB3bSwgc2l6ZW9mKCpt
ZXNvbikpOwo+PiAgIAlpZiAoSVNfRVJSKGNoaXApKQo+PiAgIAkJcmV0dXJuIFBUUl9FUlIoY2hp
cCk7Cj4+ICAgCW1lc29uID0gdG9fbWVzb25fcHdtKGNoaXApOwo+PiBAQCAtNzEzLDcgKzcyNyw3
IEBAIHN0YXRpYyBpbnQgbWVzb25fcHdtX3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBk
ZXYpCj4+ICAgCXNwaW5fbG9ja19pbml0KCZtZXNvbi0+bG9jayk7Cj4+ICAgCWNoaXAtPm9wcyA9
ICZtZXNvbl9wd21fb3BzOwo+PiAgIAo+PiAtCW1lc29uLT5kYXRhID0gb2ZfZGV2aWNlX2dldF9t
YXRjaF9kYXRhKCZwZGV2LT5kZXYpOwo+PiArCW1lc29uLT5kYXRhID0gcGRhdGE7Cj4+ICAgCj4+
ICAgCWVyciA9IG1lc29uLT5kYXRhLT5jaGFubmVsc19pbml0KGNoaXApOwo+PiAgIAlpZiAoZXJy
IDwgMCkKPiBPdGhlcndpc2UgbG9va3MgZmluZS4KPiAKPiBCZXN0IHJlZ2FyZHMKPiBVd2UKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9n
aWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
