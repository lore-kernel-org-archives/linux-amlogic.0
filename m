Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B78606A31A
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 12:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PSa7ELwS;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=xEKbEjOm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wecULg8JoPCpNCyA+pdczItzRysQgS31hjOc5eGPwB4=; b=PSa7ELwS9sCIxal1Y2VVIfeNc3
	QR2q4m9B9p+CX8gUdlOJ7gsIwAzYvneQlwtfwSDuakpx2l1TkaOQArNnjzkuhm/O8fQUZwla/D6iM
	vcRmgzPciJAN0ArGCrJJj13XvBQNKi+U/30J0TcHICE6DigcqJWwD+KnVwupD9bXSY+/t1C9h14Ka
	ZPNc9JmjCUUk7ZB9jCENtKYRlKFI5+gHqczyeNjSIVPOcxqTynT7NTAx5aDbjvwrR1Hs+J9lvfGcl
	NpeOninR+spNMCewlcxrLeom0snrsuMMu2nitsJdTM+p4cI/bCsi8de0SsK17w/+Fl3hrw+c0FAmr
	+ITukDWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcQd-00000007zLU-36Pa;
	Mon, 21 Dec 2026 12:23:47 +0000
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcQa-00000007zKi-33Pz;
	Mon, 21 Dec 2026 12:23:46 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kF2BwDaLbiCQQRz2+TH/r1Xa3dxLpxT9dKSsDsvEtjKbosm7ZR/JgSwR0+fq95opOARrwrpK1kpl36ja2DAIuF85Xb7es6gmIhroQziGzRgiNlGpcDeEI0unWD7+cAxi2gU+LiYLN+eOkCNfAZBfyr7zTshW0tZhxXz8H7EDXeMV5V7pQfHrxrZNO3p7owSZ04ZNgI3RkRBoqEFiHisj6eVxGvVpRAbDsjqDk4svIeZd6HxnVTbP/hRfeMkVD4QeUVZ6P9RoSaRHyLb6I6QHqfyURGdRf8Px/Wjhr0r3hn7DwCNwuQXrudaJcwyzlsEWPTnevAJOaxEMDHDeJmh9Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=caYKlgquixbYnL4Cj/uJ58p4H51Q12Ofr5V+URVWH1M=;
 b=XGuXriidKZvQZ4YEWnwqcfozp4swBKiToeS4+5Q5ismDUQxbOn7910O0FmupdZCGfaM0J5XIQB1AE92Qt9tBOSoUZ9cU3snvEcnoDOpT2uyGrsnBlkC775MYTqfshsEFZYbPZKGIc35cFYkX/xrhmXGFjM8m6Asn4JU+E+IXHNEPMkLPeOfJ2JZm0yXqBRkY70DzhKUGnZ0RlYJpHvlod7yLC+XrA30G6CenLdCzpon8pRM1FAqdAgmNJYDbNHzaW2M1p0JYrtubRYTJWGBoKP4yNBvfagJjsLgxwBxDQpbrprRtJbChtTJrgjOdEnXAPIx7V/gZGsyywXjCqxZm3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=caYKlgquixbYnL4Cj/uJ58p4H51Q12Ofr5V+URVWH1M=;
 b=xEKbEjOmqQ2/l91mMcyhY/ACZSjSQVWc8Mz7YvFrBsZb7h/5rt3eVeL8tWELyuZpl/4GdxxETRS8VhIiA1biD1NoLwo1p11EPUxowGrjScePUFLmSHm5TDkNyxZmumGcDgoL/9WqmNxoAXZ3lMdHjlDihQxp6MFwAc0mj9wmYL4ojuT2dRrYjZveDp/mI8jOtIdDnT8KjdcSNunXItbgLTc0xUQlmrHH606+cfQhO2dmIHuChCuXgoy4/EaWUay69nmQXl2/I2hQ05ekwXcvMVlToon0x9BJQnFqWkFN+5xK+xlF3ALnd2ErfSgBp35y9J/oe9APNzD1u2/9l9yyYA==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by KUXPR03MB10632.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 12:23:32 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%4]) with mapi id 15.21.0731.010; Mon, 21 Dec 2026
 12:23:32 +0000
Message-ID: <e6eac847-05cb-4488-af21-0c9c62e297bf@amlogic.com>
Date: Mon, 21 Dec 2026 20:23:28 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] clk: meson: Add Amlogic SC2 support
To: Mayank Raut <msingh2127@gmail.com>, Jerome Brunet <jbrunet@baylibre.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Yu Tu <yu.tu@amlogic.com>, linux-amlogic@lists.infradead.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com>
 <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
 <CAEsGsFkTZiFM98McBHi2SJqmS_NOCCq=sDq-KZhAUSBYdEJi4A@mail.gmail.com>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <CAEsGsFkTZiFM98McBHi2SJqmS_NOCCq=sDq-KZhAUSBYdEJi4A@mail.gmail.com>
X-ClientProxiedBy: SE2P216CA0012.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:117::12) To KL1PR03MB7149.apcprd03.prod.outlook.com
 (2603:1096:820:ca::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|KUXPR03MB10632:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1e05b6be-5602-4a7c-a4d2-795f514bf125
request-id: 8b260b73-d2fe-465c-182e-08df5f5d3a1b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|366016|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|6133799003|56012099006|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 6+/OlAEc/KW8LA4yTOWghxdzr1aVqnsKX8bPJFbyiEBrsFCpQL19d3ZY7SlYFbHnv39sAxoHzN1BRDB6rwPcPLyox07DtNztCjdExFywmANv43s3+oZsAq/S/ihe/Z2jxFkzNylx8TyNq3ELjXFVyCsXyzKaFI6s3C3eKPvg9RUK9hea9oGgVyQhC84k3pMu+XVALGjP1TLnYQ4x6uNfmN2W8jX51s9Q1hjCB7lkC2w7aUqxst1nklxQ8JkuZGwtagPmt2QQumr7FwuMXXkN05zJQT3PN/y35O5EUkLeTlo677mKHHGuBmc5gu8/tBgf2w2I4hFCd1G1SOq8fEtwl9oNIwSN7HYVlcU59E3RgcOlcdK9Vrp9szIa+vg7mj0vceCuXfPhJT5+/EwXyu1hfHElArEYlaz99rrq84xtaSDEc04UsjZxFE3EiQLvHFW7rYAQZXXdnjxJ0xwAlHHMl1PxAkiFUU2dLYrR+EUIcwO7HMEOnUQ8v5mItHxLie8PpiQEdnpyjtz9PQ5OD+3/bOJEooIlo02lcUC5fpvvR0ARKB1J10ZBK3zEXX3A2whEsRUT10wpSu3QjHzSH7mf1GvvgSIHGoo0eRNYYaG77P/SYRKWzYlwKFK9bMPK7Slp
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(6133799003)(56012099006)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Vkt3djlMd0ZEQ3l5YWtFTm9sTmUzSnNmZjlLSStjd3JxRlpna2ZUdy9JZmty?=
 =?utf-8?B?OFRqbTVyMUNMeU54cm5wN0RBRHQ5TXBKVFBubXBkVUxLUUdRWGFnaitqZEZV?=
 =?utf-8?B?WEIveklGZWlqbG52RWdjdU9MQlVQaHZqZzJLNlQ0ZVFQbjJWSVpHU1RQRk91?=
 =?utf-8?B?TnM1Z0ZVdTVJc050ZmVCcXViSFF2Q3Q3WXdJUHAvemRoQlkwamtWSzAzOVFl?=
 =?utf-8?B?Y093ZkdYMkpMVU1pT1RSdzZ2RkRpb0UwVTY1UTBkbmhYYXZQbVV6VklFckFK?=
 =?utf-8?B?b0VjOE51dWhCOFlMVWFxUmgwa1BvenoxL0tBVjAxeGFFdngzdmMyR3ZJbkxz?=
 =?utf-8?B?NmlYL1cwYWloS0kwOHlRSEVla0RMMEpxYklsNU53VXErMVlEUlN3clM0eGtL?=
 =?utf-8?B?SlFpcENXOUxZYUdTMGl2WjJUWFdabHYrYjdYUW91dUp1SGZ1cmpvSjdOWDFN?=
 =?utf-8?B?cUJkcDJOQVdFR0xzUWY3ZHBoUUU1aUNkbXBKNGsxd0k2d2tSS3g5KzZUYXk3?=
 =?utf-8?B?eFBVNndHM2d1blZPbHY1ekVwU1crKzVqZnFoMmNWWEgrbm56VWRHc2x3VkNx?=
 =?utf-8?B?NTRsUWgxZFRleW02YVd1UnV2dWYzWVVlVlhDU3JOZ2p0QVI2cmNOYXp0SS9y?=
 =?utf-8?B?bG1HQk9qeEwxVEtUZ0x1S2h6MW80d1pRQWNJai94K09LRHVMY0VMVGJuOExj?=
 =?utf-8?B?MENYY1lhTlVXTThPTTd3dTdJeE9YcFhSRW5jampadnVYNXQ5aTZsNEVlc1Rt?=
 =?utf-8?B?cXFpSm9waTRHTnVWS1pOYWd4S3IxYUlOYjlMcHVrNFdTSGFSeHJjZzRDbjVn?=
 =?utf-8?B?cDVxTWo4anRoTW5rbmR2TkRIbHllSWsvYWNTd3VSOTIrUmN6WEpJckVNbHpy?=
 =?utf-8?B?RkMxL3dDbXg0Ti9IZjVLZ2g0QjNzSDM5M2x6TWVObE1pRXZCaGFPWXBPVDFa?=
 =?utf-8?B?aTR5VXRIYnVKOUIzRGpscHFab0FrQUdudTFQQllpdjJHUXk2N0NqVDFJL3FX?=
 =?utf-8?B?TG51ZmplS3dWZWtHYm1qSVVXNTdPbFBKV3hFKy9BNHE0YlRLVnhhc1liTlVB?=
 =?utf-8?B?UThuUXpiS2duS2RwTXBQUzMrbWFqTUFXYXpJalRxdHV0Ym9BM1h2c290MUxH?=
 =?utf-8?B?aE93RXE2WVBDbTkzOUJqL0pnbDRUcUI4MElwNU1iSzY2QWtRMTNGbTh4UlpX?=
 =?utf-8?B?Njc4SDF5R3VGbWRENVA3K29KeE1TYWdzVzRNWE8yMDEzQmlOeDh3eTNNcnB1?=
 =?utf-8?B?RGJ4YUJZZFpSRnFodmE5dlZwWXBROUJ1cFRpZjVOdERDNWllWFE0SFF2RkQv?=
 =?utf-8?B?azNlbCtNNFhlVU9YbTVvelhhZkRwT2h6REQ0ZG13OU1mNUEzQUhPVksxSVBq?=
 =?utf-8?B?VWxBK2MxQ1QxYXlCTTByNGw5VU5OVGV0RkxLTkJJMVFvcFZ0blU0MkVnaTV5?=
 =?utf-8?B?akdJbWgvR29xYnhPL01IdWNOcDBnVlpZc3pHRWp1M3ZRVHk2YTk0b3dNa2Nq?=
 =?utf-8?B?ajFJVjBNb2ZQSERJQ29UNnBKcFJWejZyZXJqQWJJVzJ5Q3FPNkcwNytHS3JU?=
 =?utf-8?B?elF3allSSEJjZFZ6VUJOaXhsWGxGbVYvdk81eTQwMXZRVm9UdVFPZS9Xbjla?=
 =?utf-8?B?L0xtajdQZ3RsZUw5TUF4U01pTnF4ejEyL0F2UFNRZDhmTmhHQ2hDelNFZkd5?=
 =?utf-8?B?a2ZYalZ4enFuN21McHhrVVgzMGRoc3NicFdzSjA1ajlnZ0FLcW4rZFpDUzEz?=
 =?utf-8?B?TEtJSk5GSjBTZ1BkZC9jTkNsNDN5YjVhZEJVSW5pcTRKcitoc3NMWkJobnRC?=
 =?utf-8?B?dFdzNUJrK2VWSTVZMEdLVEZ5R0pKMEFoMy9ZSUdwR3ErT3pRNlJUaU9yYldK?=
 =?utf-8?B?S25rS3FaNEFMMDNDb0dTTkVUUFpNQ1kzVlNHWXFqRDVVUW5ka3ZnV3JrKzJp?=
 =?utf-8?B?R2hRcXZjaWRTZkF2OGFnZTRmVG1yTEFDL1pBRVZPcXVLLzVUYVN2Uis3K1JE?=
 =?utf-8?B?cnJIWWZYbnQ1OXZpejlPdmR4YnJsU1VxN2JlcUc2bWNWUnpXZ2piMHozN0hO?=
 =?utf-8?B?dVVQUG5LK0tYNW1rWU8wbCsxTUVZdktncWlpYzQveHozSHlvWFNEVGVpNitr?=
 =?utf-8?B?ZnAwT1FxVHB1V3FxZ2hqUjZHalRmREZlUWRSRnRnNlN3Z29iN2lsYWlBZndB?=
 =?utf-8?B?ZWJCaHN6YTlOamhPbXlBNnNJNllqU1RiNHdrM0plRHJSc1o2a2I3U0hEYVlU?=
 =?utf-8?B?cWcwN3VRS0ExbXUyWnlodTRieWJibGVOMFc5TnJGcmR2cjdWdjhyalBwaW1n?=
 =?utf-8?B?bGU1MHlBeVZiOGpSb0NYaTY1V0NHOGppSndTRkpRMG1LTjJCcjBsZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b260b73-d2fe-465c-182e-08df5f5d3a1b
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 12:23:32.3407
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qK9qtePT9aXIDHUSlsrIc6y3uwtidkB5kVPXKBc5lloT9A6SGrz26/Ik2BKNC5xQParlEsiFKo2FpEJE1vPrfA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR03MB10632
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_042344_774749_8B03117A 
X-CRM114-Status: GOOD (  22.76  )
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ck9uIDEyLzIxLzIwMjYgNTozMyBQTSwgTWF5YW5rIFJhdXQgd3JvdGU6Cj4gSGkgSmVyb21lLAo+
Cj4+IEJlaW5nIHRoYXQgY2xvc2UgSSBzdXNwZWN0IHRoZSBpcCBhcmUgYWN0dWFsbHkgdGhlIHNh
bWUgaXAsIGp1c3Qgbm90Cj4+IGRvY3VtZW50ZWQgb3IgaW1wbGVtZW50ZWQgaW4gdGhlIEFNTCBT
REsuIElmIGl0IGlzIG5vdCBuZWNlc3NhcnksIEknZAo+PiBwcmVmZXIgdG8gbm90IGFkZCBhbm90
aGVyIG1hdGNoIGZvciB0aGlzLgo+IFRoYW5rcyBmb3IgcG9pbnRpbmcgdGhpcyBvdXQuIEkgb3Zl
cnN0YXRlZCB0aGUgaGFyZHdhcmUgZGlmZmVyZW5jZQo+IGluIHYxLiBBbWxvZ2ljJ3MgNS40IFND
MiBjbG9jayBoZWFkZXIgWzFdIG9taXRzIENMS0NUUkxfREVNT0RfQ0xLX0NUUkwsCj4gd2hpY2gg
dGhlIFM0IGhlYWRlciBbMl0gZGVmaW5lcyBhdCAweDIwMC4gVGhhdCBkb2Vzbid0IGVzdGFibGlz
aCB0aGF0Cj4gdGhlIHJlZ2lzdGVyIGlzIGFic2VudCBpbiBzaWxpY29uLgo+Cj4gTXkgY29uY2Vy
biB3YXMgdGhhdCB0aGUgUzQgZGVtb2R1bGF0b3IgY29yZSBhbmQgZXh0ZXJuYWwgQURDIGNsb2Nr
cwo+IGJvdGggYWNjZXNzIHRoYXQgb2Zmc2V0LiBJIHRlc3RlZCBTQzIgd2l0aCB0aG9zZSBjbG9j
a3Mgb21pdHRlZCwgc28KPiB0aGUgYm9vdCB0ZXN0IGRvZXNuJ3QgdGVsbCB1cyB3aGV0aGVyIHRo
ZSBmdWxsIFM0IHRhYmxlIGlzIHNhZmUgdG8gdXNlLgo+Cj4gVGhlIFBMTCBhbHJlYWR5IHVzZXMg
dGhlIFM0IGRhdGEsIHNvIEkgY2FuIGRyb3AgdGhlIGV4dHJhIGRyaXZlciBtYXRjaAo+IGFuZCB1
c2UgYW4gUzQgZmFsbGJhY2sgdGhlcmUuIEZvciB0aGUgcGVyaXBoZXJhbCBjb250cm9sbGVyIEkn
bGwgd2FpdAo+IGZvciBKaWFuJ3MgaW5wdXQgYmVmb3JlIHBvc3RpbmcgYSByZXZpc2lvbi4KCgpI
aSBKZXJvbWUgJiBNYXlhbmssCgoKSSBjb21wYXJlZCB0aGUgc2MyIGFuZCBzNCBjbG9jayBjb250
cm9sbGVycy4KVGhleSBhcmUgY2xvc2UsIGJ1dCBub3QgaWRlbnRpY2FsLiBUaGUgZGlmZmVyZW5j
ZXMgZmFsbCBpbnRvIHRocmVlIHBhcnRzOgoKClBMTDoKKiBzYzIgaGFzIGEgUENJZSBQTEwsIHM0
IGRvZXMgbm90LgoqIFRoZSBoaWZpIFBMTCBmcmFjIHByZWNpc2lvbiBpcyBkaWZmZXJlbnQ6IG9u
IHNjMiB0aGUgZnJhYyBiYXNlIGlzIDJeMTcsCgogwqAgwqB3aGlsZSBvbiBzNCB0aGUgZnJhYyB1
c2VzIGEgZml4ZWQgZGVjaW1hbCB3ZWlnaHQgcHJlY2lzaW9uIG9mIDEwMDAwMC4KCiogVGhlIG90
aGVyIFBMTCBJUHMgYXJlIHRoZSBzYW1lIG9uIGJvdGguCgoKQ1BVOgoqIHNjMiBoYXMgYSBEU1Ug
dW5pdCwgczQgZG9lcyBub3QuCgoKUGVyaXBoZXJhbHM6Ciogc2MyIGhhcyBkc3AsIDI1bSwgaGNv
ZGVjLCBoZXZjYiwgd2F2ZSBhbmQgc3BpY2MxLCB3aGljaCBzNCBkb2VzIG5vdC4KKiBzNCBoYXMg
aGRjcCBhbmQgZGVtb2QsIHdoaWNoIHNjMiBkb2VzIG5vdC4KKiBUaGUgc3lzIGdhdGUgY2xvY2tz
IGFyZSBhbHNvIGEgbGl0dGxlIGRpZmZlcmVudCBiZXR3ZWVuIHRoZW0uCgoKU28gdGhlIHR3byBj
b250cm9sbGVycyBjYW5ub3QganVzdCBzaGFyZSBvbmUgc2V0IG9mIGNsb2NrIGRhdGE7IHNjMgpu
ZWVkcyBpdHMgb3duIGRhdGEgd2hpbGUgcmV1c2luZyB0aGUgY29tbW9uIGNvZGUKCgo+IFsxXSBo
dHRwczovL25lc3Qtb3Blbi1zb3VyY2UuZ29vZ2xlc291cmNlLmNvbS9tYW5pZmVzdF9yZXBvcy9r
ZXJuZWwvKy8zODI2OTQ0YTkxNjBiNmU5YjhjYzg4M2Q5Njk2YmM1MTZmNGNmMDE5L2RyaXZlcnMv
Y2xrL21lc29uL3NjMi5oCj4gWzJdIGh0dHBzOi8vbmVzdC1vcGVuLXNvdXJjZS5nb29nbGVzb3Vy
Y2UuY29tL21hbmlmZXN0X3JlcG9zL2tlcm5lbC8rLzM4MjY5NDRhOTE2MGI2ZTliOGNjODgzZDk2
OTZiYzUxNmY0Y2YwMTkvZHJpdmVycy9jbGsvbWVzb24vczQuaCM5MQo+Cj4gVGhhbmtzLAo+IE1h
eWFuawo+Cj4gT24gU3VuLCBEZWMgMjAsIDIwMjYgYXQgODoxMOKAr1BNIEplcm9tZSBCcnVuZXQg
PGpicnVuZXRAYmF5bGlicmUuY29tPiB3cm90ZToKPj4gT24gU2F0IDE5IERlYyAyMDI2IGF0IDEx
OjAyLCBNYXlhbmsgUmF1dCB2aWEgQjQgUmVsYXkgPGRldm51bGwrbXNpbmdoMjEyNy5nbWFpbC5j
b21Aa2VybmVsLm9yZz4gd3JvdGU6Cj4+Cj4+PiBUaGUgQW1sb2dpYyBTQzIgKFM5MDVYNCkgc2hh
cmVzIHRoZSBTNCBjbG9jayByZWdpc3RlciBsYXlvdXQsIGJ1dCB0aGUKPj4+IEFtbG9naWMgNS40
IHZlbmRvciByZWdpc3RlciBtYXAgZm9yIFNDMiBsYWNrcyBDTEtDVFJMX0RFTU9EX0NMS19DVFJM
Cj4+PiAoMHgyMDApLiBCb3RoIHRoZSBkZW1vZHVsYXRvciBjb3JlIGFuZCB0aGUgZXh0ZXJuYWwg
QURDIGNsb2NrIHVzZQo+Pj4gdGhpcyByZWdpc3RlciBvbiBTNC4KPj4+Cj4+PiBSZXVzZSB0aGUg
UzQgUExMIHByb3ZpZGVyIGFuZCBjbG9jayBJRHMuIEEgc2VwYXJhdGUgU0MyIHBlcmlwaGVyYWwK
Pj4+IGNsb2NrIHRhYmxlIG9taXRzIGJvdGggY2xvY2sgcGF0aHMgYW5kIHRoZSBkZW1vZHVsYXRv
ciBidXMgZ2F0ZSB3aGlsZQo+Pj4gcHJlc2VydmluZyB0aGUgSURzIG9mIHRoZSByZW1haW5pbmcg
Y2xvY2tzLgo+Pj4KPj4+IFRoZXNlIHR3byBwYXRjaGVzIGFwcGx5IGluZGVwZW5kZW50bHkgb2Yg
dGhlIG90aGVyIFNDMiBzZXJpZXMuCj4+Pgo+Pj4gVGVzdGluZzogQm9vdGVkIG5leHQtMjAyNjEy
MTcgd2l0aCB0aGUgY29tYmluZWQgU0MyIGFuZCB0aGVybWFsIHBhdGNoZXMKPj4+IG9uIGEgSmlv
IEpNU0MyMDBBIChTOTA1WDQpIGludG8gRGViaWFuIDEzLgo+Pj4gZU1NQyByYW4gYXQgNTAgTUh6
IGFuZCBTRElPIGVudW1lcmF0ZWQgaW4gU0RSMTA0IG1vZGUuIFRoZSBjbG9jawo+Pj4gbGlzdCBj
b250YWluZWQgbmVpdGhlciBkZW1vZHVsYXRvciBub3IgQURDIGV4dGVybmFsIGNsb2Nrcy4KPj4+
Cj4+PiBUb29sIHVzZTogQ2xhdWRlIChBbnRocm9waWMpIGFuZCBHUFQgKE9wZW5BSSkgYXNzaXN0
ZWQgd2l0aCBwb3J0aW5nLAo+Pj4gYnVpbGRzLCBoYXJkd2FyZSB0ZXN0cyBhbmQgZHJhZnRpbmcg
dGhlc2Ugbm90ZXMuCj4+IEJlaW5nIHRoYXQgY2xvc2UgSSBzdXNwZWN0IHRoZSBpcCBhcmUgYWN0
dWFsbHkgdGhlIHNhbWUgaXAsIGp1c3Qgbm90Cj4+IGRvY3VtZW50ZWQgb3IgaW1wbGVtZW50ZWQg
aW4gdGhlIEFNTCBTREsuIElmIGl0IGlzIG5vdCBuZWNlc3NhcnksIEknZAo+PiBwcmVmZXIgdG8g
bm90IGFkZCBhbm90aGVyIG1hdGNoIGZvciB0aGlzLgo+Pgo+PiBKaWFuLCBjb3VsZCB5b3UgY29t
bWVudCBvbiB0aGlzIHBsZWFzZSA/Cj4+Cj4+PiAtLS0KPj4+IE1heWFuayBSYXV0ICgyKToKPj4+
ICAgICAgICBkdC1iaW5kaW5nczogY2xvY2s6IGFtbG9naWM6IEFkZCBTQzIgUExMIGFuZCBwZXJp
cGhlcmFscyBjbG9jayBjb250cm9sbGVycwo+Pj4gICAgICAgIGNsazogbWVzb246IHM0OiBBZGQg
U0MyIHN1cHBvcnQKPj4+Cj4+PiAgIC4uLi9jbG9jay9hbWxvZ2ljLHM0LXBlcmlwaGVyYWxzLWNs
a2MueWFtbCAgICAgICAgIHwgICA0ICstCj4+PiAgIC4uLi9iaW5kaW5ncy9jbG9jay9hbWxvZ2lj
LHM0LXBsbC1jbGtjLnlhbWwgICAgICAgIHwgICA0ICstCj4+PiAgIGRyaXZlcnMvY2xrL21lc29u
L3M0LXBlcmlwaGVyYWxzLmMgICAgICAgICAgICAgICAgIHwgMjQzICsrKysrKysrKysrKysrKysr
KysrKwo+Pj4gICBkcml2ZXJzL2Nsay9tZXNvbi9zNC1wbGwuYyAgICAgICAgICAgICAgICAgICAg
ICAgICB8ICAgNCArCj4+PiAgIDQgZmlsZXMgY2hhbmdlZCwgMjUzIGluc2VydGlvbnMoKyksIDIg
ZGVsZXRpb25zKC0pCj4+PiAtLS0KPj4+IGJhc2UtY29tbWl0OiA0ZWM2YmM4MGNjZTE1MzRmZTAy
YWQxMGYwMzFhNDc5NTJiN2FmZmE3Cj4+PiBjaGFuZ2UtaWQ6IDIwMjYxMjE5LXNjMi1jbGstYzNj
MTZkZjY2N2Y3Cj4+Pgo+Pj4gQmVzdCByZWdhcmRzLAo+Pj4gLS0KPj4+IE1heWFuayBSYXV0IDxt
c2luZ2gyMTI3QGdtYWlsLmNvbT4KPj4+Cj4+Pgo+Pj4KPj4+IF9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCj4+PiBsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlz
dAo+Pj4gbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCj4+PiBodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMKPj4gLS0KPj4gSmVy
b21lCgotLQoKSmlhbgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5m
cmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LWFtbG9naWMK
